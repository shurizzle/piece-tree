mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nnoremap <silent> <buffer> <nowait> <expr> ab getline(1)| catch | echo v:exception | endtry
try | echo maparg('ab', '') | catch | echo v:exception | endtry
try | echo maparg('ab', 'n') | catch | echo v:exception | endtry
try | echo maparg('ab', 'i') | catch | echo v:exception | endtry
try | echo maparg('ab', 'c') | catch | echo v:exception | endtry
try | echo maparg('ab', 'v') | catch | echo v:exception | endtry
try | echo maparg('ab', 'x') | catch | echo v:exception | endtry
try | echo maparg('ab', 's') | catch | echo v:exception | endtry
try | echo maparg('ab', 'o') | catch | echo v:exception | endtry
try | echo maparg('ab', 'l') | catch | echo v:exception | endtry
try | echo maparg('ab', 't') | catch | echo v:exception | endtry
try | echo maparg('ab', '!') | catch | echo v:exception | endtry
try | echo maparg('ab', 'z') | catch | echo v:exception | endtry
try | echo maparg('ab', 'nv') | catch | echo v:exception | endtry
try | echo maparg('ab', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('\x', '') | catch | echo v:exception | endtry
try | echo maparg('\x', 'n') | catch | echo v:exception | endtry
try | echo maparg('\x', 'i') | catch | echo v:exception | endtry
try | echo maparg('\x', 'c') | catch | echo v:exception | endtry
try | echo maparg('\x', 'v') | catch | echo v:exception | endtry
try | echo maparg('\x', 'x') | catch | echo v:exception | endtry
try | echo maparg('\x', 's') | catch | echo v:exception | endtry
try | echo maparg('\x', 'o') | catch | echo v:exception | endtry
try | echo maparg('\x', 'l') | catch | echo v:exception | endtry
try | echo maparg('\x', 't') | catch | echo v:exception | endtry
try | echo maparg('\x', '!') | catch | echo v:exception | endtry
try | echo maparg('\x', 'z') | catch | echo v:exception | endtry
try | echo maparg('\x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('\x', 'no') | catch | echo v:exception | endtry
try | echo maparg('q', '') | catch | echo v:exception | endtry
try | echo maparg('q', 'n') | catch | echo v:exception | endtry
try | echo maparg('q', 'i') | catch | echo v:exception | endtry
try | echo maparg('q', 'c') | catch | echo v:exception | endtry
try | echo maparg('q', 'v') | catch | echo v:exception | endtry
try | echo maparg('q', 'x') | catch | echo v:exception | endtry
try | echo maparg('q', 's') | catch | echo v:exception | endtry
try | echo maparg('q', 'o') | catch | echo v:exception | endtry
try | echo maparg('q', 'l') | catch | echo v:exception | endtry
try | echo maparg('q', 't') | catch | echo v:exception | endtry
try | echo maparg('q', '!') | catch | echo v:exception | endtry
try | echo maparg('q', 'z') | catch | echo v:exception | endtry
try | echo maparg('q', 'nv') | catch | echo v:exception | endtry
try | echo maparg('q', 'no') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 's') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 't') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '!') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 's') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'no') | catch | echo v:exception | endtry
try | echo maparg('w', '') | catch | echo v:exception | endtry
try | echo maparg('w', 'n') | catch | echo v:exception | endtry
try | echo maparg('w', 'i') | catch | echo v:exception | endtry
try | echo maparg('w', 'c') | catch | echo v:exception | endtry
try | echo maparg('w', 'v') | catch | echo v:exception | endtry
try | echo maparg('w', 'x') | catch | echo v:exception | endtry
try | echo maparg('w', 's') | catch | echo v:exception | endtry
try | echo maparg('w', 'o') | catch | echo v:exception | endtry
try | echo maparg('w', 'l') | catch | echo v:exception | endtry
try | echo maparg('w', 't') | catch | echo v:exception | endtry
try | echo maparg('w', '!') | catch | echo v:exception | endtry
try | echo maparg('w', 'z') | catch | echo v:exception | endtry
try | echo maparg('w', 'nv') | catch | echo v:exception | endtry
try | echo maparg('w', 'no') | catch | echo v:exception | endtry
try | echo maparg('i', '') | catch | echo v:exception | endtry
try | echo maparg('i', 'n') | catch | echo v:exception | endtry
try | echo maparg('i', 'i') | catch | echo v:exception | endtry
try | echo maparg('i', 'c') | catch | echo v:exception | endtry
try | echo maparg('i', 'v') | catch | echo v:exception | endtry
try | echo maparg('i', 'x') | catch | echo v:exception | endtry
try | echo maparg('i', 's') | catch | echo v:exception | endtry
try | echo maparg('i', 'o') | catch | echo v:exception | endtry
try | echo maparg('i', 'l') | catch | echo v:exception | endtry
try | echo maparg('i', 't') | catch | echo v:exception | endtry
try | echo maparg('i', '!') | catch | echo v:exception | endtry
try | echo maparg('i', 'z') | catch | echo v:exception | endtry
try | echo maparg('i', 'nv') | catch | echo v:exception | endtry
try | echo maparg('i', 'no') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('a', '') | catch | echo v:exception | endtry
try | echo maparg('a', 'n') | catch | echo v:exception | endtry
try | echo maparg('a', 'i') | catch | echo v:exception | endtry
try | echo maparg('a', 'c') | catch | echo v:exception | endtry
try | echo maparg('a', 'v') | catch | echo v:exception | endtry
try | echo maparg('a', 'x') | catch | echo v:exception | endtry
try | echo maparg('a', 's') | catch | echo v:exception | endtry
try | echo maparg('a', 'o') | catch | echo v:exception | endtry
try | echo maparg('a', 'l') | catch | echo v:exception | endtry
try | echo maparg('a', 't') | catch | echo v:exception | endtry
try | echo maparg('a', '!') | catch | echo v:exception | endtry
try | echo maparg('a', 'z') | catch | echo v:exception | endtry
try | echo maparg('a', 'nv') | catch | echo v:exception | endtry
try | echo maparg('a', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'no') | catch | echo v:exception | endtry
try | echo maparg('x', '') | catch | echo v:exception | endtry
try | echo maparg('x', 'n') | catch | echo v:exception | endtry
try | echo maparg('x', 'i') | catch | echo v:exception | endtry
try | echo maparg('x', 'c') | catch | echo v:exception | endtry
try | echo maparg('x', 'v') | catch | echo v:exception | endtry
try | echo maparg('x', 'x') | catch | echo v:exception | endtry
try | echo maparg('x', 's') | catch | echo v:exception | endtry
try | echo maparg('x', 'o') | catch | echo v:exception | endtry
try | echo maparg('x', 'l') | catch | echo v:exception | endtry
try | echo maparg('x', 't') | catch | echo v:exception | endtry
try | echo maparg('x', '!') | catch | echo v:exception | endtry
try | echo maparg('x', 'z') | catch | echo v:exception | endtry
try | echo maparg('x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('x', 'no') | catch | echo v:exception | endtry
try | echo maparg('', '') | catch | echo v:exception | endtry
try | echo maparg('', 'n') | catch | echo v:exception | endtry
try | echo maparg('', 'i') | catch | echo v:exception | endtry
try | echo maparg('', 'c') | catch | echo v:exception | endtry
try | echo maparg('', 'v') | catch | echo v:exception | endtry
try | echo maparg('', 'x') | catch | echo v:exception | endtry
try | echo maparg('', 's') | catch | echo v:exception | endtry
try | echo maparg('', 'o') | catch | echo v:exception | endtry
try | echo maparg('', 'l') | catch | echo v:exception | endtry
try | echo maparg('', 't') | catch | echo v:exception | endtry
try | echo maparg('', '!') | catch | echo v:exception | endtry
try | echo maparg('', 'z') | catch | echo v:exception | endtry
try | echo maparg('', 'nv') | catch | echo v:exception | endtry
try | echo maparg('', 'no') | catch | echo v:exception | endtry
try | echo maparg('^A', '') | catch | echo v:exception | endtry
try | echo maparg('^A', 'n') | catch | echo v:exception | endtry
try | echo maparg('^A', 'i') | catch | echo v:exception | endtry
try | echo maparg('^A', 'c') | catch | echo v:exception | endtry
try | echo maparg('^A', 'v') | catch | echo v:exception | endtry
try | echo maparg('^A', 'x') | catch | echo v:exception | endtry
try | echo maparg('^A', 's') | catch | echo v:exception | endtry
try | echo maparg('^A', 'o') | catch | echo v:exception | endtry
try | echo maparg('^A', 'l') | catch | echo v:exception | endtry
try | echo maparg('^A', 't') | catch | echo v:exception | endtry
try | echo maparg('^A', '!') | catch | echo v:exception | endtry
try | echo maparg('^A', 'z') | catch | echo v:exception | endtry
try | echo maparg('^A', 'nv') | catch | echo v:exception | endtry
try | echo maparg('^A', 'no') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 's') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 't') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '!') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'no') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nnoremap <silent> <buffer> <nowait> <expr> ab getline(1)| catch | echo v:exception | endtry
try | echo F(maparg('ab', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '!', 0, 1)) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nnoremap <silent> <buffer> <nowait> <expr> ab getline(1)| catch | echo v:exception | endtry
try | echo mapcheck('a', '') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('a', 't') | catch | echo v:exception | endtry
try | echo mapcheck('a', '!') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 't') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '!') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 't') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('q', '') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('q', 't') | catch | echo v:exception | endtry
try | echo mapcheck('q', '!') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 't') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('w', '') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('w', 't') | catch | echo v:exception | endtry
try | echo mapcheck('w', '!') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 't') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '!') | catch | echo v:exception | endtry
try | echo mapcheck('i', '') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('i', 't') | catch | echo v:exception | endtry
try | echo mapcheck('i', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('x', '') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '!') | catch | echo v:exception | endtry
try | echo mapcheck('', '') | catch | echo v:exception | endtry
try | echo mapcheck('', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('', 't') | catch | echo v:exception | endtry
try | echo mapcheck('', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '!') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nnoremap <silent> <buffer> <nowait> <expr> ab getline(1)| catch | echo v:exception | endtry
try | echo hasmapto('', '') | catch | echo v:exception | endtry
try | echo hasmapto('', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('', 's') | catch | echo v:exception | endtry
try | echo hasmapto('', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('', 't') | catch | echo v:exception | endtry
try | echo hasmapto('', '!') | catch | echo v:exception | endtry
try | echo hasmapto('', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('x', '') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('x', 's') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('x', 't') | catch | echo v:exception | endtry
try | echo hasmapto('x', '!') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('y', '') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('y', 's') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('y', 't') | catch | echo v:exception | endtry
try | echo hasmapto('y', '!') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('f', '') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('f', 's') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('f', 't') | catch | echo v:exception | endtry
try | echo hasmapto('f', '!') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 's') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 't') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '!') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('=', '') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('=', 's') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('=', 't') | catch | echo v:exception | endtry
try | echo hasmapto('=', '!') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('b', '') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('b', 's') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('b', 't') | catch | echo v:exception | endtry
try | echo hasmapto('b', '!') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('w', '') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('w', 's') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('w', 't') | catch | echo v:exception | endtry
try | echo hasmapto('w', '!') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'ic') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nnoremap <silent> <buffer> <nowait> <expr> ab getline(1)| catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs . v:val.mode . v:val.buffer') | catch | echo v:exception | endtry
try | echo maplist(1) | catch | echo v:exception | endtry
try | echo len(maplist()) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | inoremap <C-a> <Esc>x<lt>y<Space>| catch | echo v:exception | endtry
try | echo maparg('ab', '') | catch | echo v:exception | endtry
try | echo maparg('ab', 'n') | catch | echo v:exception | endtry
try | echo maparg('ab', 'i') | catch | echo v:exception | endtry
try | echo maparg('ab', 'c') | catch | echo v:exception | endtry
try | echo maparg('ab', 'v') | catch | echo v:exception | endtry
try | echo maparg('ab', 'x') | catch | echo v:exception | endtry
try | echo maparg('ab', 's') | catch | echo v:exception | endtry
try | echo maparg('ab', 'o') | catch | echo v:exception | endtry
try | echo maparg('ab', 'l') | catch | echo v:exception | endtry
try | echo maparg('ab', 't') | catch | echo v:exception | endtry
try | echo maparg('ab', '!') | catch | echo v:exception | endtry
try | echo maparg('ab', 'z') | catch | echo v:exception | endtry
try | echo maparg('ab', 'nv') | catch | echo v:exception | endtry
try | echo maparg('ab', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('\x', '') | catch | echo v:exception | endtry
try | echo maparg('\x', 'n') | catch | echo v:exception | endtry
try | echo maparg('\x', 'i') | catch | echo v:exception | endtry
try | echo maparg('\x', 'c') | catch | echo v:exception | endtry
try | echo maparg('\x', 'v') | catch | echo v:exception | endtry
try | echo maparg('\x', 'x') | catch | echo v:exception | endtry
try | echo maparg('\x', 's') | catch | echo v:exception | endtry
try | echo maparg('\x', 'o') | catch | echo v:exception | endtry
try | echo maparg('\x', 'l') | catch | echo v:exception | endtry
try | echo maparg('\x', 't') | catch | echo v:exception | endtry
try | echo maparg('\x', '!') | catch | echo v:exception | endtry
try | echo maparg('\x', 'z') | catch | echo v:exception | endtry
try | echo maparg('\x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('\x', 'no') | catch | echo v:exception | endtry
try | echo maparg('q', '') | catch | echo v:exception | endtry
try | echo maparg('q', 'n') | catch | echo v:exception | endtry
try | echo maparg('q', 'i') | catch | echo v:exception | endtry
try | echo maparg('q', 'c') | catch | echo v:exception | endtry
try | echo maparg('q', 'v') | catch | echo v:exception | endtry
try | echo maparg('q', 'x') | catch | echo v:exception | endtry
try | echo maparg('q', 's') | catch | echo v:exception | endtry
try | echo maparg('q', 'o') | catch | echo v:exception | endtry
try | echo maparg('q', 'l') | catch | echo v:exception | endtry
try | echo maparg('q', 't') | catch | echo v:exception | endtry
try | echo maparg('q', '!') | catch | echo v:exception | endtry
try | echo maparg('q', 'z') | catch | echo v:exception | endtry
try | echo maparg('q', 'nv') | catch | echo v:exception | endtry
try | echo maparg('q', 'no') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 's') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 't') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '!') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 's') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'no') | catch | echo v:exception | endtry
try | echo maparg('w', '') | catch | echo v:exception | endtry
try | echo maparg('w', 'n') | catch | echo v:exception | endtry
try | echo maparg('w', 'i') | catch | echo v:exception | endtry
try | echo maparg('w', 'c') | catch | echo v:exception | endtry
try | echo maparg('w', 'v') | catch | echo v:exception | endtry
try | echo maparg('w', 'x') | catch | echo v:exception | endtry
try | echo maparg('w', 's') | catch | echo v:exception | endtry
try | echo maparg('w', 'o') | catch | echo v:exception | endtry
try | echo maparg('w', 'l') | catch | echo v:exception | endtry
try | echo maparg('w', 't') | catch | echo v:exception | endtry
try | echo maparg('w', '!') | catch | echo v:exception | endtry
try | echo maparg('w', 'z') | catch | echo v:exception | endtry
try | echo maparg('w', 'nv') | catch | echo v:exception | endtry
try | echo maparg('w', 'no') | catch | echo v:exception | endtry
try | echo maparg('i', '') | catch | echo v:exception | endtry
try | echo maparg('i', 'n') | catch | echo v:exception | endtry
try | echo maparg('i', 'i') | catch | echo v:exception | endtry
try | echo maparg('i', 'c') | catch | echo v:exception | endtry
try | echo maparg('i', 'v') | catch | echo v:exception | endtry
try | echo maparg('i', 'x') | catch | echo v:exception | endtry
try | echo maparg('i', 's') | catch | echo v:exception | endtry
try | echo maparg('i', 'o') | catch | echo v:exception | endtry
try | echo maparg('i', 'l') | catch | echo v:exception | endtry
try | echo maparg('i', 't') | catch | echo v:exception | endtry
try | echo maparg('i', '!') | catch | echo v:exception | endtry
try | echo maparg('i', 'z') | catch | echo v:exception | endtry
try | echo maparg('i', 'nv') | catch | echo v:exception | endtry
try | echo maparg('i', 'no') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('a', '') | catch | echo v:exception | endtry
try | echo maparg('a', 'n') | catch | echo v:exception | endtry
try | echo maparg('a', 'i') | catch | echo v:exception | endtry
try | echo maparg('a', 'c') | catch | echo v:exception | endtry
try | echo maparg('a', 'v') | catch | echo v:exception | endtry
try | echo maparg('a', 'x') | catch | echo v:exception | endtry
try | echo maparg('a', 's') | catch | echo v:exception | endtry
try | echo maparg('a', 'o') | catch | echo v:exception | endtry
try | echo maparg('a', 'l') | catch | echo v:exception | endtry
try | echo maparg('a', 't') | catch | echo v:exception | endtry
try | echo maparg('a', '!') | catch | echo v:exception | endtry
try | echo maparg('a', 'z') | catch | echo v:exception | endtry
try | echo maparg('a', 'nv') | catch | echo v:exception | endtry
try | echo maparg('a', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'no') | catch | echo v:exception | endtry
try | echo maparg('x', '') | catch | echo v:exception | endtry
try | echo maparg('x', 'n') | catch | echo v:exception | endtry
try | echo maparg('x', 'i') | catch | echo v:exception | endtry
try | echo maparg('x', 'c') | catch | echo v:exception | endtry
try | echo maparg('x', 'v') | catch | echo v:exception | endtry
try | echo maparg('x', 'x') | catch | echo v:exception | endtry
try | echo maparg('x', 's') | catch | echo v:exception | endtry
try | echo maparg('x', 'o') | catch | echo v:exception | endtry
try | echo maparg('x', 'l') | catch | echo v:exception | endtry
try | echo maparg('x', 't') | catch | echo v:exception | endtry
try | echo maparg('x', '!') | catch | echo v:exception | endtry
try | echo maparg('x', 'z') | catch | echo v:exception | endtry
try | echo maparg('x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('x', 'no') | catch | echo v:exception | endtry
try | echo maparg('', '') | catch | echo v:exception | endtry
try | echo maparg('', 'n') | catch | echo v:exception | endtry
try | echo maparg('', 'i') | catch | echo v:exception | endtry
try | echo maparg('', 'c') | catch | echo v:exception | endtry
try | echo maparg('', 'v') | catch | echo v:exception | endtry
try | echo maparg('', 'x') | catch | echo v:exception | endtry
try | echo maparg('', 's') | catch | echo v:exception | endtry
try | echo maparg('', 'o') | catch | echo v:exception | endtry
try | echo maparg('', 'l') | catch | echo v:exception | endtry
try | echo maparg('', 't') | catch | echo v:exception | endtry
try | echo maparg('', '!') | catch | echo v:exception | endtry
try | echo maparg('', 'z') | catch | echo v:exception | endtry
try | echo maparg('', 'nv') | catch | echo v:exception | endtry
try | echo maparg('', 'no') | catch | echo v:exception | endtry
try | echo maparg('^A', '') | catch | echo v:exception | endtry
try | echo maparg('^A', 'n') | catch | echo v:exception | endtry
try | echo maparg('^A', 'i') | catch | echo v:exception | endtry
try | echo maparg('^A', 'c') | catch | echo v:exception | endtry
try | echo maparg('^A', 'v') | catch | echo v:exception | endtry
try | echo maparg('^A', 'x') | catch | echo v:exception | endtry
try | echo maparg('^A', 's') | catch | echo v:exception | endtry
try | echo maparg('^A', 'o') | catch | echo v:exception | endtry
try | echo maparg('^A', 'l') | catch | echo v:exception | endtry
try | echo maparg('^A', 't') | catch | echo v:exception | endtry
try | echo maparg('^A', '!') | catch | echo v:exception | endtry
try | echo maparg('^A', 'z') | catch | echo v:exception | endtry
try | echo maparg('^A', 'nv') | catch | echo v:exception | endtry
try | echo maparg('^A', 'no') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 's') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 't') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '!') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'no') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | inoremap <C-a> <Esc>x<lt>y<Space>| catch | echo v:exception | endtry
try | echo F(maparg('ab', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '!', 0, 1)) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | inoremap <C-a> <Esc>x<lt>y<Space>| catch | echo v:exception | endtry
try | echo mapcheck('a', '') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('a', 't') | catch | echo v:exception | endtry
try | echo mapcheck('a', '!') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 't') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '!') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 't') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('q', '') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('q', 't') | catch | echo v:exception | endtry
try | echo mapcheck('q', '!') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 't') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('w', '') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('w', 't') | catch | echo v:exception | endtry
try | echo mapcheck('w', '!') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 't') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '!') | catch | echo v:exception | endtry
try | echo mapcheck('i', '') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('i', 't') | catch | echo v:exception | endtry
try | echo mapcheck('i', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('x', '') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '!') | catch | echo v:exception | endtry
try | echo mapcheck('', '') | catch | echo v:exception | endtry
try | echo mapcheck('', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('', 't') | catch | echo v:exception | endtry
try | echo mapcheck('', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '!') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | inoremap <C-a> <Esc>x<lt>y<Space>| catch | echo v:exception | endtry
try | echo hasmapto('', '') | catch | echo v:exception | endtry
try | echo hasmapto('', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('', 's') | catch | echo v:exception | endtry
try | echo hasmapto('', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('', 't') | catch | echo v:exception | endtry
try | echo hasmapto('', '!') | catch | echo v:exception | endtry
try | echo hasmapto('', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('x', '') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('x', 's') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('x', 't') | catch | echo v:exception | endtry
try | echo hasmapto('x', '!') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('y', '') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('y', 's') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('y', 't') | catch | echo v:exception | endtry
try | echo hasmapto('y', '!') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('f', '') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('f', 's') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('f', 't') | catch | echo v:exception | endtry
try | echo hasmapto('f', '!') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 's') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 't') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '!') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('=', '') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('=', 's') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('=', 't') | catch | echo v:exception | endtry
try | echo hasmapto('=', '!') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('b', '') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('b', 's') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('b', 't') | catch | echo v:exception | endtry
try | echo hasmapto('b', '!') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('w', '') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('w', 's') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('w', 't') | catch | echo v:exception | endtry
try | echo hasmapto('w', '!') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'ic') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | inoremap <C-a> <Esc>x<lt>y<Space>| catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs . v:val.mode . v:val.buffer') | catch | echo v:exception | endtry
try | echo maplist(1) | catch | echo v:exception | endtry
try | echo len(maplist()) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | map <Leader>x <SID>f| catch | echo v:exception | endtry
try | echo maparg('ab', '') | catch | echo v:exception | endtry
try | echo maparg('ab', 'n') | catch | echo v:exception | endtry
try | echo maparg('ab', 'i') | catch | echo v:exception | endtry
try | echo maparg('ab', 'c') | catch | echo v:exception | endtry
try | echo maparg('ab', 'v') | catch | echo v:exception | endtry
try | echo maparg('ab', 'x') | catch | echo v:exception | endtry
try | echo maparg('ab', 's') | catch | echo v:exception | endtry
try | echo maparg('ab', 'o') | catch | echo v:exception | endtry
try | echo maparg('ab', 'l') | catch | echo v:exception | endtry
try | echo maparg('ab', 't') | catch | echo v:exception | endtry
try | echo maparg('ab', '!') | catch | echo v:exception | endtry
try | echo maparg('ab', 'z') | catch | echo v:exception | endtry
try | echo maparg('ab', 'nv') | catch | echo v:exception | endtry
try | echo maparg('ab', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('\x', '') | catch | echo v:exception | endtry
try | echo maparg('\x', 'n') | catch | echo v:exception | endtry
try | echo maparg('\x', 'i') | catch | echo v:exception | endtry
try | echo maparg('\x', 'c') | catch | echo v:exception | endtry
try | echo maparg('\x', 'v') | catch | echo v:exception | endtry
try | echo maparg('\x', 'x') | catch | echo v:exception | endtry
try | echo maparg('\x', 's') | catch | echo v:exception | endtry
try | echo maparg('\x', 'o') | catch | echo v:exception | endtry
try | echo maparg('\x', 'l') | catch | echo v:exception | endtry
try | echo maparg('\x', 't') | catch | echo v:exception | endtry
try | echo maparg('\x', '!') | catch | echo v:exception | endtry
try | echo maparg('\x', 'z') | catch | echo v:exception | endtry
try | echo maparg('\x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('\x', 'no') | catch | echo v:exception | endtry
try | echo maparg('q', '') | catch | echo v:exception | endtry
try | echo maparg('q', 'n') | catch | echo v:exception | endtry
try | echo maparg('q', 'i') | catch | echo v:exception | endtry
try | echo maparg('q', 'c') | catch | echo v:exception | endtry
try | echo maparg('q', 'v') | catch | echo v:exception | endtry
try | echo maparg('q', 'x') | catch | echo v:exception | endtry
try | echo maparg('q', 's') | catch | echo v:exception | endtry
try | echo maparg('q', 'o') | catch | echo v:exception | endtry
try | echo maparg('q', 'l') | catch | echo v:exception | endtry
try | echo maparg('q', 't') | catch | echo v:exception | endtry
try | echo maparg('q', '!') | catch | echo v:exception | endtry
try | echo maparg('q', 'z') | catch | echo v:exception | endtry
try | echo maparg('q', 'nv') | catch | echo v:exception | endtry
try | echo maparg('q', 'no') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 's') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 't') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '!') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 's') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'no') | catch | echo v:exception | endtry
try | echo maparg('w', '') | catch | echo v:exception | endtry
try | echo maparg('w', 'n') | catch | echo v:exception | endtry
try | echo maparg('w', 'i') | catch | echo v:exception | endtry
try | echo maparg('w', 'c') | catch | echo v:exception | endtry
try | echo maparg('w', 'v') | catch | echo v:exception | endtry
try | echo maparg('w', 'x') | catch | echo v:exception | endtry
try | echo maparg('w', 's') | catch | echo v:exception | endtry
try | echo maparg('w', 'o') | catch | echo v:exception | endtry
try | echo maparg('w', 'l') | catch | echo v:exception | endtry
try | echo maparg('w', 't') | catch | echo v:exception | endtry
try | echo maparg('w', '!') | catch | echo v:exception | endtry
try | echo maparg('w', 'z') | catch | echo v:exception | endtry
try | echo maparg('w', 'nv') | catch | echo v:exception | endtry
try | echo maparg('w', 'no') | catch | echo v:exception | endtry
try | echo maparg('i', '') | catch | echo v:exception | endtry
try | echo maparg('i', 'n') | catch | echo v:exception | endtry
try | echo maparg('i', 'i') | catch | echo v:exception | endtry
try | echo maparg('i', 'c') | catch | echo v:exception | endtry
try | echo maparg('i', 'v') | catch | echo v:exception | endtry
try | echo maparg('i', 'x') | catch | echo v:exception | endtry
try | echo maparg('i', 's') | catch | echo v:exception | endtry
try | echo maparg('i', 'o') | catch | echo v:exception | endtry
try | echo maparg('i', 'l') | catch | echo v:exception | endtry
try | echo maparg('i', 't') | catch | echo v:exception | endtry
try | echo maparg('i', '!') | catch | echo v:exception | endtry
try | echo maparg('i', 'z') | catch | echo v:exception | endtry
try | echo maparg('i', 'nv') | catch | echo v:exception | endtry
try | echo maparg('i', 'no') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('a', '') | catch | echo v:exception | endtry
try | echo maparg('a', 'n') | catch | echo v:exception | endtry
try | echo maparg('a', 'i') | catch | echo v:exception | endtry
try | echo maparg('a', 'c') | catch | echo v:exception | endtry
try | echo maparg('a', 'v') | catch | echo v:exception | endtry
try | echo maparg('a', 'x') | catch | echo v:exception | endtry
try | echo maparg('a', 's') | catch | echo v:exception | endtry
try | echo maparg('a', 'o') | catch | echo v:exception | endtry
try | echo maparg('a', 'l') | catch | echo v:exception | endtry
try | echo maparg('a', 't') | catch | echo v:exception | endtry
try | echo maparg('a', '!') | catch | echo v:exception | endtry
try | echo maparg('a', 'z') | catch | echo v:exception | endtry
try | echo maparg('a', 'nv') | catch | echo v:exception | endtry
try | echo maparg('a', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'no') | catch | echo v:exception | endtry
try | echo maparg('x', '') | catch | echo v:exception | endtry
try | echo maparg('x', 'n') | catch | echo v:exception | endtry
try | echo maparg('x', 'i') | catch | echo v:exception | endtry
try | echo maparg('x', 'c') | catch | echo v:exception | endtry
try | echo maparg('x', 'v') | catch | echo v:exception | endtry
try | echo maparg('x', 'x') | catch | echo v:exception | endtry
try | echo maparg('x', 's') | catch | echo v:exception | endtry
try | echo maparg('x', 'o') | catch | echo v:exception | endtry
try | echo maparg('x', 'l') | catch | echo v:exception | endtry
try | echo maparg('x', 't') | catch | echo v:exception | endtry
try | echo maparg('x', '!') | catch | echo v:exception | endtry
try | echo maparg('x', 'z') | catch | echo v:exception | endtry
try | echo maparg('x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('x', 'no') | catch | echo v:exception | endtry
try | echo maparg('', '') | catch | echo v:exception | endtry
try | echo maparg('', 'n') | catch | echo v:exception | endtry
try | echo maparg('', 'i') | catch | echo v:exception | endtry
try | echo maparg('', 'c') | catch | echo v:exception | endtry
try | echo maparg('', 'v') | catch | echo v:exception | endtry
try | echo maparg('', 'x') | catch | echo v:exception | endtry
try | echo maparg('', 's') | catch | echo v:exception | endtry
try | echo maparg('', 'o') | catch | echo v:exception | endtry
try | echo maparg('', 'l') | catch | echo v:exception | endtry
try | echo maparg('', 't') | catch | echo v:exception | endtry
try | echo maparg('', '!') | catch | echo v:exception | endtry
try | echo maparg('', 'z') | catch | echo v:exception | endtry
try | echo maparg('', 'nv') | catch | echo v:exception | endtry
try | echo maparg('', 'no') | catch | echo v:exception | endtry
try | echo maparg('^A', '') | catch | echo v:exception | endtry
try | echo maparg('^A', 'n') | catch | echo v:exception | endtry
try | echo maparg('^A', 'i') | catch | echo v:exception | endtry
try | echo maparg('^A', 'c') | catch | echo v:exception | endtry
try | echo maparg('^A', 'v') | catch | echo v:exception | endtry
try | echo maparg('^A', 'x') | catch | echo v:exception | endtry
try | echo maparg('^A', 's') | catch | echo v:exception | endtry
try | echo maparg('^A', 'o') | catch | echo v:exception | endtry
try | echo maparg('^A', 'l') | catch | echo v:exception | endtry
try | echo maparg('^A', 't') | catch | echo v:exception | endtry
try | echo maparg('^A', '!') | catch | echo v:exception | endtry
try | echo maparg('^A', 'z') | catch | echo v:exception | endtry
try | echo maparg('^A', 'nv') | catch | echo v:exception | endtry
try | echo maparg('^A', 'no') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 's') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 't') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '!') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'no') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | map <Leader>x <SID>f| catch | echo v:exception | endtry
try | echo F(maparg('ab', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '!', 0, 1)) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | map <Leader>x <SID>f| catch | echo v:exception | endtry
try | echo mapcheck('a', '') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('a', 't') | catch | echo v:exception | endtry
try | echo mapcheck('a', '!') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 't') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '!') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 't') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('q', '') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('q', 't') | catch | echo v:exception | endtry
try | echo mapcheck('q', '!') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 't') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('w', '') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('w', 't') | catch | echo v:exception | endtry
try | echo mapcheck('w', '!') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 't') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '!') | catch | echo v:exception | endtry
try | echo mapcheck('i', '') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('i', 't') | catch | echo v:exception | endtry
try | echo mapcheck('i', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('x', '') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '!') | catch | echo v:exception | endtry
try | echo mapcheck('', '') | catch | echo v:exception | endtry
try | echo mapcheck('', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('', 't') | catch | echo v:exception | endtry
try | echo mapcheck('', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '!') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | map <Leader>x <SID>f| catch | echo v:exception | endtry
try | echo hasmapto('', '') | catch | echo v:exception | endtry
try | echo hasmapto('', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('', 's') | catch | echo v:exception | endtry
try | echo hasmapto('', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('', 't') | catch | echo v:exception | endtry
try | echo hasmapto('', '!') | catch | echo v:exception | endtry
try | echo hasmapto('', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('x', '') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('x', 's') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('x', 't') | catch | echo v:exception | endtry
try | echo hasmapto('x', '!') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('y', '') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('y', 's') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('y', 't') | catch | echo v:exception | endtry
try | echo hasmapto('y', '!') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('f', '') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('f', 's') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('f', 't') | catch | echo v:exception | endtry
try | echo hasmapto('f', '!') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 's') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 't') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '!') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('=', '') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('=', 's') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('=', 't') | catch | echo v:exception | endtry
try | echo hasmapto('=', '!') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('b', '') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('b', 's') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('b', 't') | catch | echo v:exception | endtry
try | echo hasmapto('b', '!') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('w', '') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('w', 's') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('w', 't') | catch | echo v:exception | endtry
try | echo hasmapto('w', '!') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'ic') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | map <Leader>x <SID>f| catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs . v:val.mode . v:val.buffer') | catch | echo v:exception | endtry
try | echo maplist(1) | catch | echo v:exception | endtry
try | echo len(maplist()) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap q <Nop>| catch | echo v:exception | endtry
try | echo maparg('ab', '') | catch | echo v:exception | endtry
try | echo maparg('ab', 'n') | catch | echo v:exception | endtry
try | echo maparg('ab', 'i') | catch | echo v:exception | endtry
try | echo maparg('ab', 'c') | catch | echo v:exception | endtry
try | echo maparg('ab', 'v') | catch | echo v:exception | endtry
try | echo maparg('ab', 'x') | catch | echo v:exception | endtry
try | echo maparg('ab', 's') | catch | echo v:exception | endtry
try | echo maparg('ab', 'o') | catch | echo v:exception | endtry
try | echo maparg('ab', 'l') | catch | echo v:exception | endtry
try | echo maparg('ab', 't') | catch | echo v:exception | endtry
try | echo maparg('ab', '!') | catch | echo v:exception | endtry
try | echo maparg('ab', 'z') | catch | echo v:exception | endtry
try | echo maparg('ab', 'nv') | catch | echo v:exception | endtry
try | echo maparg('ab', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('\x', '') | catch | echo v:exception | endtry
try | echo maparg('\x', 'n') | catch | echo v:exception | endtry
try | echo maparg('\x', 'i') | catch | echo v:exception | endtry
try | echo maparg('\x', 'c') | catch | echo v:exception | endtry
try | echo maparg('\x', 'v') | catch | echo v:exception | endtry
try | echo maparg('\x', 'x') | catch | echo v:exception | endtry
try | echo maparg('\x', 's') | catch | echo v:exception | endtry
try | echo maparg('\x', 'o') | catch | echo v:exception | endtry
try | echo maparg('\x', 'l') | catch | echo v:exception | endtry
try | echo maparg('\x', 't') | catch | echo v:exception | endtry
try | echo maparg('\x', '!') | catch | echo v:exception | endtry
try | echo maparg('\x', 'z') | catch | echo v:exception | endtry
try | echo maparg('\x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('\x', 'no') | catch | echo v:exception | endtry
try | echo maparg('q', '') | catch | echo v:exception | endtry
try | echo maparg('q', 'n') | catch | echo v:exception | endtry
try | echo maparg('q', 'i') | catch | echo v:exception | endtry
try | echo maparg('q', 'c') | catch | echo v:exception | endtry
try | echo maparg('q', 'v') | catch | echo v:exception | endtry
try | echo maparg('q', 'x') | catch | echo v:exception | endtry
try | echo maparg('q', 's') | catch | echo v:exception | endtry
try | echo maparg('q', 'o') | catch | echo v:exception | endtry
try | echo maparg('q', 'l') | catch | echo v:exception | endtry
try | echo maparg('q', 't') | catch | echo v:exception | endtry
try | echo maparg('q', '!') | catch | echo v:exception | endtry
try | echo maparg('q', 'z') | catch | echo v:exception | endtry
try | echo maparg('q', 'nv') | catch | echo v:exception | endtry
try | echo maparg('q', 'no') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 's') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 't') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '!') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 's') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'no') | catch | echo v:exception | endtry
try | echo maparg('w', '') | catch | echo v:exception | endtry
try | echo maparg('w', 'n') | catch | echo v:exception | endtry
try | echo maparg('w', 'i') | catch | echo v:exception | endtry
try | echo maparg('w', 'c') | catch | echo v:exception | endtry
try | echo maparg('w', 'v') | catch | echo v:exception | endtry
try | echo maparg('w', 'x') | catch | echo v:exception | endtry
try | echo maparg('w', 's') | catch | echo v:exception | endtry
try | echo maparg('w', 'o') | catch | echo v:exception | endtry
try | echo maparg('w', 'l') | catch | echo v:exception | endtry
try | echo maparg('w', 't') | catch | echo v:exception | endtry
try | echo maparg('w', '!') | catch | echo v:exception | endtry
try | echo maparg('w', 'z') | catch | echo v:exception | endtry
try | echo maparg('w', 'nv') | catch | echo v:exception | endtry
try | echo maparg('w', 'no') | catch | echo v:exception | endtry
try | echo maparg('i', '') | catch | echo v:exception | endtry
try | echo maparg('i', 'n') | catch | echo v:exception | endtry
try | echo maparg('i', 'i') | catch | echo v:exception | endtry
try | echo maparg('i', 'c') | catch | echo v:exception | endtry
try | echo maparg('i', 'v') | catch | echo v:exception | endtry
try | echo maparg('i', 'x') | catch | echo v:exception | endtry
try | echo maparg('i', 's') | catch | echo v:exception | endtry
try | echo maparg('i', 'o') | catch | echo v:exception | endtry
try | echo maparg('i', 'l') | catch | echo v:exception | endtry
try | echo maparg('i', 't') | catch | echo v:exception | endtry
try | echo maparg('i', '!') | catch | echo v:exception | endtry
try | echo maparg('i', 'z') | catch | echo v:exception | endtry
try | echo maparg('i', 'nv') | catch | echo v:exception | endtry
try | echo maparg('i', 'no') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('a', '') | catch | echo v:exception | endtry
try | echo maparg('a', 'n') | catch | echo v:exception | endtry
try | echo maparg('a', 'i') | catch | echo v:exception | endtry
try | echo maparg('a', 'c') | catch | echo v:exception | endtry
try | echo maparg('a', 'v') | catch | echo v:exception | endtry
try | echo maparg('a', 'x') | catch | echo v:exception | endtry
try | echo maparg('a', 's') | catch | echo v:exception | endtry
try | echo maparg('a', 'o') | catch | echo v:exception | endtry
try | echo maparg('a', 'l') | catch | echo v:exception | endtry
try | echo maparg('a', 't') | catch | echo v:exception | endtry
try | echo maparg('a', '!') | catch | echo v:exception | endtry
try | echo maparg('a', 'z') | catch | echo v:exception | endtry
try | echo maparg('a', 'nv') | catch | echo v:exception | endtry
try | echo maparg('a', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'no') | catch | echo v:exception | endtry
try | echo maparg('x', '') | catch | echo v:exception | endtry
try | echo maparg('x', 'n') | catch | echo v:exception | endtry
try | echo maparg('x', 'i') | catch | echo v:exception | endtry
try | echo maparg('x', 'c') | catch | echo v:exception | endtry
try | echo maparg('x', 'v') | catch | echo v:exception | endtry
try | echo maparg('x', 'x') | catch | echo v:exception | endtry
try | echo maparg('x', 's') | catch | echo v:exception | endtry
try | echo maparg('x', 'o') | catch | echo v:exception | endtry
try | echo maparg('x', 'l') | catch | echo v:exception | endtry
try | echo maparg('x', 't') | catch | echo v:exception | endtry
try | echo maparg('x', '!') | catch | echo v:exception | endtry
try | echo maparg('x', 'z') | catch | echo v:exception | endtry
try | echo maparg('x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('x', 'no') | catch | echo v:exception | endtry
try | echo maparg('', '') | catch | echo v:exception | endtry
try | echo maparg('', 'n') | catch | echo v:exception | endtry
try | echo maparg('', 'i') | catch | echo v:exception | endtry
try | echo maparg('', 'c') | catch | echo v:exception | endtry
try | echo maparg('', 'v') | catch | echo v:exception | endtry
try | echo maparg('', 'x') | catch | echo v:exception | endtry
try | echo maparg('', 's') | catch | echo v:exception | endtry
try | echo maparg('', 'o') | catch | echo v:exception | endtry
try | echo maparg('', 'l') | catch | echo v:exception | endtry
try | echo maparg('', 't') | catch | echo v:exception | endtry
try | echo maparg('', '!') | catch | echo v:exception | endtry
try | echo maparg('', 'z') | catch | echo v:exception | endtry
try | echo maparg('', 'nv') | catch | echo v:exception | endtry
try | echo maparg('', 'no') | catch | echo v:exception | endtry
try | echo maparg('^A', '') | catch | echo v:exception | endtry
try | echo maparg('^A', 'n') | catch | echo v:exception | endtry
try | echo maparg('^A', 'i') | catch | echo v:exception | endtry
try | echo maparg('^A', 'c') | catch | echo v:exception | endtry
try | echo maparg('^A', 'v') | catch | echo v:exception | endtry
try | echo maparg('^A', 'x') | catch | echo v:exception | endtry
try | echo maparg('^A', 's') | catch | echo v:exception | endtry
try | echo maparg('^A', 'o') | catch | echo v:exception | endtry
try | echo maparg('^A', 'l') | catch | echo v:exception | endtry
try | echo maparg('^A', 't') | catch | echo v:exception | endtry
try | echo maparg('^A', '!') | catch | echo v:exception | endtry
try | echo maparg('^A', 'z') | catch | echo v:exception | endtry
try | echo maparg('^A', 'nv') | catch | echo v:exception | endtry
try | echo maparg('^A', 'no') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 's') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 't') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '!') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'no') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap q <Nop>| catch | echo v:exception | endtry
try | echo F(maparg('ab', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '!', 0, 1)) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap q <Nop>| catch | echo v:exception | endtry
try | echo mapcheck('a', '') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('a', 't') | catch | echo v:exception | endtry
try | echo mapcheck('a', '!') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 't') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '!') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 't') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('q', '') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('q', 't') | catch | echo v:exception | endtry
try | echo mapcheck('q', '!') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 't') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('w', '') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('w', 't') | catch | echo v:exception | endtry
try | echo mapcheck('w', '!') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 't') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '!') | catch | echo v:exception | endtry
try | echo mapcheck('i', '') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('i', 't') | catch | echo v:exception | endtry
try | echo mapcheck('i', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('x', '') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '!') | catch | echo v:exception | endtry
try | echo mapcheck('', '') | catch | echo v:exception | endtry
try | echo mapcheck('', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('', 't') | catch | echo v:exception | endtry
try | echo mapcheck('', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '!') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap q <Nop>| catch | echo v:exception | endtry
try | echo hasmapto('', '') | catch | echo v:exception | endtry
try | echo hasmapto('', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('', 's') | catch | echo v:exception | endtry
try | echo hasmapto('', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('', 't') | catch | echo v:exception | endtry
try | echo hasmapto('', '!') | catch | echo v:exception | endtry
try | echo hasmapto('', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('x', '') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('x', 's') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('x', 't') | catch | echo v:exception | endtry
try | echo hasmapto('x', '!') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('y', '') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('y', 's') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('y', 't') | catch | echo v:exception | endtry
try | echo hasmapto('y', '!') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('f', '') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('f', 's') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('f', 't') | catch | echo v:exception | endtry
try | echo hasmapto('f', '!') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 's') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 't') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '!') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('=', '') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('=', 's') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('=', 't') | catch | echo v:exception | endtry
try | echo hasmapto('=', '!') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('b', '') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('b', 's') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('b', 't') | catch | echo v:exception | endtry
try | echo hasmapto('b', '!') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('w', '') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('w', 's') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('w', 't') | catch | echo v:exception | endtry
try | echo hasmapto('w', '!') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'ic') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap q <Nop>| catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs . v:val.mode . v:val.buffer') | catch | echo v:exception | endtry
try | echo maplist(1) | catch | echo v:exception | endtry
try | echo len(maplist()) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | cnoremap <F5> <C-R>=1<CR>| catch | echo v:exception | endtry
try | echo maparg('ab', '') | catch | echo v:exception | endtry
try | echo maparg('ab', 'n') | catch | echo v:exception | endtry
try | echo maparg('ab', 'i') | catch | echo v:exception | endtry
try | echo maparg('ab', 'c') | catch | echo v:exception | endtry
try | echo maparg('ab', 'v') | catch | echo v:exception | endtry
try | echo maparg('ab', 'x') | catch | echo v:exception | endtry
try | echo maparg('ab', 's') | catch | echo v:exception | endtry
try | echo maparg('ab', 'o') | catch | echo v:exception | endtry
try | echo maparg('ab', 'l') | catch | echo v:exception | endtry
try | echo maparg('ab', 't') | catch | echo v:exception | endtry
try | echo maparg('ab', '!') | catch | echo v:exception | endtry
try | echo maparg('ab', 'z') | catch | echo v:exception | endtry
try | echo maparg('ab', 'nv') | catch | echo v:exception | endtry
try | echo maparg('ab', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('\x', '') | catch | echo v:exception | endtry
try | echo maparg('\x', 'n') | catch | echo v:exception | endtry
try | echo maparg('\x', 'i') | catch | echo v:exception | endtry
try | echo maparg('\x', 'c') | catch | echo v:exception | endtry
try | echo maparg('\x', 'v') | catch | echo v:exception | endtry
try | echo maparg('\x', 'x') | catch | echo v:exception | endtry
try | echo maparg('\x', 's') | catch | echo v:exception | endtry
try | echo maparg('\x', 'o') | catch | echo v:exception | endtry
try | echo maparg('\x', 'l') | catch | echo v:exception | endtry
try | echo maparg('\x', 't') | catch | echo v:exception | endtry
try | echo maparg('\x', '!') | catch | echo v:exception | endtry
try | echo maparg('\x', 'z') | catch | echo v:exception | endtry
try | echo maparg('\x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('\x', 'no') | catch | echo v:exception | endtry
try | echo maparg('q', '') | catch | echo v:exception | endtry
try | echo maparg('q', 'n') | catch | echo v:exception | endtry
try | echo maparg('q', 'i') | catch | echo v:exception | endtry
try | echo maparg('q', 'c') | catch | echo v:exception | endtry
try | echo maparg('q', 'v') | catch | echo v:exception | endtry
try | echo maparg('q', 'x') | catch | echo v:exception | endtry
try | echo maparg('q', 's') | catch | echo v:exception | endtry
try | echo maparg('q', 'o') | catch | echo v:exception | endtry
try | echo maparg('q', 'l') | catch | echo v:exception | endtry
try | echo maparg('q', 't') | catch | echo v:exception | endtry
try | echo maparg('q', '!') | catch | echo v:exception | endtry
try | echo maparg('q', 'z') | catch | echo v:exception | endtry
try | echo maparg('q', 'nv') | catch | echo v:exception | endtry
try | echo maparg('q', 'no') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 's') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 't') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '!') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 's') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'no') | catch | echo v:exception | endtry
try | echo maparg('w', '') | catch | echo v:exception | endtry
try | echo maparg('w', 'n') | catch | echo v:exception | endtry
try | echo maparg('w', 'i') | catch | echo v:exception | endtry
try | echo maparg('w', 'c') | catch | echo v:exception | endtry
try | echo maparg('w', 'v') | catch | echo v:exception | endtry
try | echo maparg('w', 'x') | catch | echo v:exception | endtry
try | echo maparg('w', 's') | catch | echo v:exception | endtry
try | echo maparg('w', 'o') | catch | echo v:exception | endtry
try | echo maparg('w', 'l') | catch | echo v:exception | endtry
try | echo maparg('w', 't') | catch | echo v:exception | endtry
try | echo maparg('w', '!') | catch | echo v:exception | endtry
try | echo maparg('w', 'z') | catch | echo v:exception | endtry
try | echo maparg('w', 'nv') | catch | echo v:exception | endtry
try | echo maparg('w', 'no') | catch | echo v:exception | endtry
try | echo maparg('i', '') | catch | echo v:exception | endtry
try | echo maparg('i', 'n') | catch | echo v:exception | endtry
try | echo maparg('i', 'i') | catch | echo v:exception | endtry
try | echo maparg('i', 'c') | catch | echo v:exception | endtry
try | echo maparg('i', 'v') | catch | echo v:exception | endtry
try | echo maparg('i', 'x') | catch | echo v:exception | endtry
try | echo maparg('i', 's') | catch | echo v:exception | endtry
try | echo maparg('i', 'o') | catch | echo v:exception | endtry
try | echo maparg('i', 'l') | catch | echo v:exception | endtry
try | echo maparg('i', 't') | catch | echo v:exception | endtry
try | echo maparg('i', '!') | catch | echo v:exception | endtry
try | echo maparg('i', 'z') | catch | echo v:exception | endtry
try | echo maparg('i', 'nv') | catch | echo v:exception | endtry
try | echo maparg('i', 'no') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('a', '') | catch | echo v:exception | endtry
try | echo maparg('a', 'n') | catch | echo v:exception | endtry
try | echo maparg('a', 'i') | catch | echo v:exception | endtry
try | echo maparg('a', 'c') | catch | echo v:exception | endtry
try | echo maparg('a', 'v') | catch | echo v:exception | endtry
try | echo maparg('a', 'x') | catch | echo v:exception | endtry
try | echo maparg('a', 's') | catch | echo v:exception | endtry
try | echo maparg('a', 'o') | catch | echo v:exception | endtry
try | echo maparg('a', 'l') | catch | echo v:exception | endtry
try | echo maparg('a', 't') | catch | echo v:exception | endtry
try | echo maparg('a', '!') | catch | echo v:exception | endtry
try | echo maparg('a', 'z') | catch | echo v:exception | endtry
try | echo maparg('a', 'nv') | catch | echo v:exception | endtry
try | echo maparg('a', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'no') | catch | echo v:exception | endtry
try | echo maparg('x', '') | catch | echo v:exception | endtry
try | echo maparg('x', 'n') | catch | echo v:exception | endtry
try | echo maparg('x', 'i') | catch | echo v:exception | endtry
try | echo maparg('x', 'c') | catch | echo v:exception | endtry
try | echo maparg('x', 'v') | catch | echo v:exception | endtry
try | echo maparg('x', 'x') | catch | echo v:exception | endtry
try | echo maparg('x', 's') | catch | echo v:exception | endtry
try | echo maparg('x', 'o') | catch | echo v:exception | endtry
try | echo maparg('x', 'l') | catch | echo v:exception | endtry
try | echo maparg('x', 't') | catch | echo v:exception | endtry
try | echo maparg('x', '!') | catch | echo v:exception | endtry
try | echo maparg('x', 'z') | catch | echo v:exception | endtry
try | echo maparg('x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('x', 'no') | catch | echo v:exception | endtry
try | echo maparg('', '') | catch | echo v:exception | endtry
try | echo maparg('', 'n') | catch | echo v:exception | endtry
try | echo maparg('', 'i') | catch | echo v:exception | endtry
try | echo maparg('', 'c') | catch | echo v:exception | endtry
try | echo maparg('', 'v') | catch | echo v:exception | endtry
try | echo maparg('', 'x') | catch | echo v:exception | endtry
try | echo maparg('', 's') | catch | echo v:exception | endtry
try | echo maparg('', 'o') | catch | echo v:exception | endtry
try | echo maparg('', 'l') | catch | echo v:exception | endtry
try | echo maparg('', 't') | catch | echo v:exception | endtry
try | echo maparg('', '!') | catch | echo v:exception | endtry
try | echo maparg('', 'z') | catch | echo v:exception | endtry
try | echo maparg('', 'nv') | catch | echo v:exception | endtry
try | echo maparg('', 'no') | catch | echo v:exception | endtry
try | echo maparg('^A', '') | catch | echo v:exception | endtry
try | echo maparg('^A', 'n') | catch | echo v:exception | endtry
try | echo maparg('^A', 'i') | catch | echo v:exception | endtry
try | echo maparg('^A', 'c') | catch | echo v:exception | endtry
try | echo maparg('^A', 'v') | catch | echo v:exception | endtry
try | echo maparg('^A', 'x') | catch | echo v:exception | endtry
try | echo maparg('^A', 's') | catch | echo v:exception | endtry
try | echo maparg('^A', 'o') | catch | echo v:exception | endtry
try | echo maparg('^A', 'l') | catch | echo v:exception | endtry
try | echo maparg('^A', 't') | catch | echo v:exception | endtry
try | echo maparg('^A', '!') | catch | echo v:exception | endtry
try | echo maparg('^A', 'z') | catch | echo v:exception | endtry
try | echo maparg('^A', 'nv') | catch | echo v:exception | endtry
try | echo maparg('^A', 'no') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 's') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 't') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '!') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'no') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | cnoremap <F5> <C-R>=1<CR>| catch | echo v:exception | endtry
try | echo F(maparg('ab', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '!', 0, 1)) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | cnoremap <F5> <C-R>=1<CR>| catch | echo v:exception | endtry
try | echo mapcheck('a', '') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('a', 't') | catch | echo v:exception | endtry
try | echo mapcheck('a', '!') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 't') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '!') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 't') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('q', '') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('q', 't') | catch | echo v:exception | endtry
try | echo mapcheck('q', '!') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 't') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('w', '') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('w', 't') | catch | echo v:exception | endtry
try | echo mapcheck('w', '!') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 't') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '!') | catch | echo v:exception | endtry
try | echo mapcheck('i', '') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('i', 't') | catch | echo v:exception | endtry
try | echo mapcheck('i', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('x', '') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '!') | catch | echo v:exception | endtry
try | echo mapcheck('', '') | catch | echo v:exception | endtry
try | echo mapcheck('', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('', 't') | catch | echo v:exception | endtry
try | echo mapcheck('', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '!') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | cnoremap <F5> <C-R>=1<CR>| catch | echo v:exception | endtry
try | echo hasmapto('', '') | catch | echo v:exception | endtry
try | echo hasmapto('', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('', 's') | catch | echo v:exception | endtry
try | echo hasmapto('', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('', 't') | catch | echo v:exception | endtry
try | echo hasmapto('', '!') | catch | echo v:exception | endtry
try | echo hasmapto('', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('x', '') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('x', 's') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('x', 't') | catch | echo v:exception | endtry
try | echo hasmapto('x', '!') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('y', '') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('y', 's') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('y', 't') | catch | echo v:exception | endtry
try | echo hasmapto('y', '!') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('f', '') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('f', 's') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('f', 't') | catch | echo v:exception | endtry
try | echo hasmapto('f', '!') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 's') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 't') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '!') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('=', '') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('=', 's') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('=', 't') | catch | echo v:exception | endtry
try | echo hasmapto('=', '!') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('b', '') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('b', 's') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('b', 't') | catch | echo v:exception | endtry
try | echo hasmapto('b', '!') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('w', '') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('w', 's') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('w', 't') | catch | echo v:exception | endtry
try | echo hasmapto('w', '!') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'ic') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | cnoremap <F5> <C-R>=1<CR>| catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs . v:val.mode . v:val.buffer') | catch | echo v:exception | endtry
try | echo maplist(1) | catch | echo v:exception | endtry
try | echo len(maplist()) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | vnoremap <S-Tab> <C-V><Esc>| catch | echo v:exception | endtry
try | echo maparg('ab', '') | catch | echo v:exception | endtry
try | echo maparg('ab', 'n') | catch | echo v:exception | endtry
try | echo maparg('ab', 'i') | catch | echo v:exception | endtry
try | echo maparg('ab', 'c') | catch | echo v:exception | endtry
try | echo maparg('ab', 'v') | catch | echo v:exception | endtry
try | echo maparg('ab', 'x') | catch | echo v:exception | endtry
try | echo maparg('ab', 's') | catch | echo v:exception | endtry
try | echo maparg('ab', 'o') | catch | echo v:exception | endtry
try | echo maparg('ab', 'l') | catch | echo v:exception | endtry
try | echo maparg('ab', 't') | catch | echo v:exception | endtry
try | echo maparg('ab', '!') | catch | echo v:exception | endtry
try | echo maparg('ab', 'z') | catch | echo v:exception | endtry
try | echo maparg('ab', 'nv') | catch | echo v:exception | endtry
try | echo maparg('ab', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('\x', '') | catch | echo v:exception | endtry
try | echo maparg('\x', 'n') | catch | echo v:exception | endtry
try | echo maparg('\x', 'i') | catch | echo v:exception | endtry
try | echo maparg('\x', 'c') | catch | echo v:exception | endtry
try | echo maparg('\x', 'v') | catch | echo v:exception | endtry
try | echo maparg('\x', 'x') | catch | echo v:exception | endtry
try | echo maparg('\x', 's') | catch | echo v:exception | endtry
try | echo maparg('\x', 'o') | catch | echo v:exception | endtry
try | echo maparg('\x', 'l') | catch | echo v:exception | endtry
try | echo maparg('\x', 't') | catch | echo v:exception | endtry
try | echo maparg('\x', '!') | catch | echo v:exception | endtry
try | echo maparg('\x', 'z') | catch | echo v:exception | endtry
try | echo maparg('\x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('\x', 'no') | catch | echo v:exception | endtry
try | echo maparg('q', '') | catch | echo v:exception | endtry
try | echo maparg('q', 'n') | catch | echo v:exception | endtry
try | echo maparg('q', 'i') | catch | echo v:exception | endtry
try | echo maparg('q', 'c') | catch | echo v:exception | endtry
try | echo maparg('q', 'v') | catch | echo v:exception | endtry
try | echo maparg('q', 'x') | catch | echo v:exception | endtry
try | echo maparg('q', 's') | catch | echo v:exception | endtry
try | echo maparg('q', 'o') | catch | echo v:exception | endtry
try | echo maparg('q', 'l') | catch | echo v:exception | endtry
try | echo maparg('q', 't') | catch | echo v:exception | endtry
try | echo maparg('q', '!') | catch | echo v:exception | endtry
try | echo maparg('q', 'z') | catch | echo v:exception | endtry
try | echo maparg('q', 'nv') | catch | echo v:exception | endtry
try | echo maparg('q', 'no') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 's') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 't') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '!') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 's') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'no') | catch | echo v:exception | endtry
try | echo maparg('w', '') | catch | echo v:exception | endtry
try | echo maparg('w', 'n') | catch | echo v:exception | endtry
try | echo maparg('w', 'i') | catch | echo v:exception | endtry
try | echo maparg('w', 'c') | catch | echo v:exception | endtry
try | echo maparg('w', 'v') | catch | echo v:exception | endtry
try | echo maparg('w', 'x') | catch | echo v:exception | endtry
try | echo maparg('w', 's') | catch | echo v:exception | endtry
try | echo maparg('w', 'o') | catch | echo v:exception | endtry
try | echo maparg('w', 'l') | catch | echo v:exception | endtry
try | echo maparg('w', 't') | catch | echo v:exception | endtry
try | echo maparg('w', '!') | catch | echo v:exception | endtry
try | echo maparg('w', 'z') | catch | echo v:exception | endtry
try | echo maparg('w', 'nv') | catch | echo v:exception | endtry
try | echo maparg('w', 'no') | catch | echo v:exception | endtry
try | echo maparg('i', '') | catch | echo v:exception | endtry
try | echo maparg('i', 'n') | catch | echo v:exception | endtry
try | echo maparg('i', 'i') | catch | echo v:exception | endtry
try | echo maparg('i', 'c') | catch | echo v:exception | endtry
try | echo maparg('i', 'v') | catch | echo v:exception | endtry
try | echo maparg('i', 'x') | catch | echo v:exception | endtry
try | echo maparg('i', 's') | catch | echo v:exception | endtry
try | echo maparg('i', 'o') | catch | echo v:exception | endtry
try | echo maparg('i', 'l') | catch | echo v:exception | endtry
try | echo maparg('i', 't') | catch | echo v:exception | endtry
try | echo maparg('i', '!') | catch | echo v:exception | endtry
try | echo maparg('i', 'z') | catch | echo v:exception | endtry
try | echo maparg('i', 'nv') | catch | echo v:exception | endtry
try | echo maparg('i', 'no') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('a', '') | catch | echo v:exception | endtry
try | echo maparg('a', 'n') | catch | echo v:exception | endtry
try | echo maparg('a', 'i') | catch | echo v:exception | endtry
try | echo maparg('a', 'c') | catch | echo v:exception | endtry
try | echo maparg('a', 'v') | catch | echo v:exception | endtry
try | echo maparg('a', 'x') | catch | echo v:exception | endtry
try | echo maparg('a', 's') | catch | echo v:exception | endtry
try | echo maparg('a', 'o') | catch | echo v:exception | endtry
try | echo maparg('a', 'l') | catch | echo v:exception | endtry
try | echo maparg('a', 't') | catch | echo v:exception | endtry
try | echo maparg('a', '!') | catch | echo v:exception | endtry
try | echo maparg('a', 'z') | catch | echo v:exception | endtry
try | echo maparg('a', 'nv') | catch | echo v:exception | endtry
try | echo maparg('a', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'no') | catch | echo v:exception | endtry
try | echo maparg('x', '') | catch | echo v:exception | endtry
try | echo maparg('x', 'n') | catch | echo v:exception | endtry
try | echo maparg('x', 'i') | catch | echo v:exception | endtry
try | echo maparg('x', 'c') | catch | echo v:exception | endtry
try | echo maparg('x', 'v') | catch | echo v:exception | endtry
try | echo maparg('x', 'x') | catch | echo v:exception | endtry
try | echo maparg('x', 's') | catch | echo v:exception | endtry
try | echo maparg('x', 'o') | catch | echo v:exception | endtry
try | echo maparg('x', 'l') | catch | echo v:exception | endtry
try | echo maparg('x', 't') | catch | echo v:exception | endtry
try | echo maparg('x', '!') | catch | echo v:exception | endtry
try | echo maparg('x', 'z') | catch | echo v:exception | endtry
try | echo maparg('x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('x', 'no') | catch | echo v:exception | endtry
try | echo maparg('', '') | catch | echo v:exception | endtry
try | echo maparg('', 'n') | catch | echo v:exception | endtry
try | echo maparg('', 'i') | catch | echo v:exception | endtry
try | echo maparg('', 'c') | catch | echo v:exception | endtry
try | echo maparg('', 'v') | catch | echo v:exception | endtry
try | echo maparg('', 'x') | catch | echo v:exception | endtry
try | echo maparg('', 's') | catch | echo v:exception | endtry
try | echo maparg('', 'o') | catch | echo v:exception | endtry
try | echo maparg('', 'l') | catch | echo v:exception | endtry
try | echo maparg('', 't') | catch | echo v:exception | endtry
try | echo maparg('', '!') | catch | echo v:exception | endtry
try | echo maparg('', 'z') | catch | echo v:exception | endtry
try | echo maparg('', 'nv') | catch | echo v:exception | endtry
try | echo maparg('', 'no') | catch | echo v:exception | endtry
try | echo maparg('^A', '') | catch | echo v:exception | endtry
try | echo maparg('^A', 'n') | catch | echo v:exception | endtry
try | echo maparg('^A', 'i') | catch | echo v:exception | endtry
try | echo maparg('^A', 'c') | catch | echo v:exception | endtry
try | echo maparg('^A', 'v') | catch | echo v:exception | endtry
try | echo maparg('^A', 'x') | catch | echo v:exception | endtry
try | echo maparg('^A', 's') | catch | echo v:exception | endtry
try | echo maparg('^A', 'o') | catch | echo v:exception | endtry
try | echo maparg('^A', 'l') | catch | echo v:exception | endtry
try | echo maparg('^A', 't') | catch | echo v:exception | endtry
try | echo maparg('^A', '!') | catch | echo v:exception | endtry
try | echo maparg('^A', 'z') | catch | echo v:exception | endtry
try | echo maparg('^A', 'nv') | catch | echo v:exception | endtry
try | echo maparg('^A', 'no') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 's') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 't') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '!') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'no') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | vnoremap <S-Tab> <C-V><Esc>| catch | echo v:exception | endtry
try | echo F(maparg('ab', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '!', 0, 1)) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | vnoremap <S-Tab> <C-V><Esc>| catch | echo v:exception | endtry
try | echo mapcheck('a', '') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('a', 't') | catch | echo v:exception | endtry
try | echo mapcheck('a', '!') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 't') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '!') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 't') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('q', '') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('q', 't') | catch | echo v:exception | endtry
try | echo mapcheck('q', '!') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 't') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('w', '') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('w', 't') | catch | echo v:exception | endtry
try | echo mapcheck('w', '!') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 't') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '!') | catch | echo v:exception | endtry
try | echo mapcheck('i', '') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('i', 't') | catch | echo v:exception | endtry
try | echo mapcheck('i', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('x', '') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '!') | catch | echo v:exception | endtry
try | echo mapcheck('', '') | catch | echo v:exception | endtry
try | echo mapcheck('', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('', 't') | catch | echo v:exception | endtry
try | echo mapcheck('', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '!') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | vnoremap <S-Tab> <C-V><Esc>| catch | echo v:exception | endtry
try | echo hasmapto('', '') | catch | echo v:exception | endtry
try | echo hasmapto('', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('', 's') | catch | echo v:exception | endtry
try | echo hasmapto('', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('', 't') | catch | echo v:exception | endtry
try | echo hasmapto('', '!') | catch | echo v:exception | endtry
try | echo hasmapto('', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('x', '') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('x', 's') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('x', 't') | catch | echo v:exception | endtry
try | echo hasmapto('x', '!') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('y', '') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('y', 's') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('y', 't') | catch | echo v:exception | endtry
try | echo hasmapto('y', '!') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('f', '') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('f', 's') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('f', 't') | catch | echo v:exception | endtry
try | echo hasmapto('f', '!') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 's') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 't') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '!') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('=', '') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('=', 's') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('=', 't') | catch | echo v:exception | endtry
try | echo hasmapto('=', '!') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('b', '') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('b', 's') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('b', 't') | catch | echo v:exception | endtry
try | echo hasmapto('b', '!') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('w', '') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('w', 's') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('w', 't') | catch | echo v:exception | endtry
try | echo hasmapto('w', '!') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'ic') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | vnoremap <S-Tab> <C-V><Esc>| catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs . v:val.mode . v:val.buffer') | catch | echo v:exception | endtry
try | echo maplist(1) | catch | echo v:exception | endtry
try | echo len(maplist()) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | xnoremap <script> w b| catch | echo v:exception | endtry
try | echo maparg('ab', '') | catch | echo v:exception | endtry
try | echo maparg('ab', 'n') | catch | echo v:exception | endtry
try | echo maparg('ab', 'i') | catch | echo v:exception | endtry
try | echo maparg('ab', 'c') | catch | echo v:exception | endtry
try | echo maparg('ab', 'v') | catch | echo v:exception | endtry
try | echo maparg('ab', 'x') | catch | echo v:exception | endtry
try | echo maparg('ab', 's') | catch | echo v:exception | endtry
try | echo maparg('ab', 'o') | catch | echo v:exception | endtry
try | echo maparg('ab', 'l') | catch | echo v:exception | endtry
try | echo maparg('ab', 't') | catch | echo v:exception | endtry
try | echo maparg('ab', '!') | catch | echo v:exception | endtry
try | echo maparg('ab', 'z') | catch | echo v:exception | endtry
try | echo maparg('ab', 'nv') | catch | echo v:exception | endtry
try | echo maparg('ab', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('\x', '') | catch | echo v:exception | endtry
try | echo maparg('\x', 'n') | catch | echo v:exception | endtry
try | echo maparg('\x', 'i') | catch | echo v:exception | endtry
try | echo maparg('\x', 'c') | catch | echo v:exception | endtry
try | echo maparg('\x', 'v') | catch | echo v:exception | endtry
try | echo maparg('\x', 'x') | catch | echo v:exception | endtry
try | echo maparg('\x', 's') | catch | echo v:exception | endtry
try | echo maparg('\x', 'o') | catch | echo v:exception | endtry
try | echo maparg('\x', 'l') | catch | echo v:exception | endtry
try | echo maparg('\x', 't') | catch | echo v:exception | endtry
try | echo maparg('\x', '!') | catch | echo v:exception | endtry
try | echo maparg('\x', 'z') | catch | echo v:exception | endtry
try | echo maparg('\x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('\x', 'no') | catch | echo v:exception | endtry
try | echo maparg('q', '') | catch | echo v:exception | endtry
try | echo maparg('q', 'n') | catch | echo v:exception | endtry
try | echo maparg('q', 'i') | catch | echo v:exception | endtry
try | echo maparg('q', 'c') | catch | echo v:exception | endtry
try | echo maparg('q', 'v') | catch | echo v:exception | endtry
try | echo maparg('q', 'x') | catch | echo v:exception | endtry
try | echo maparg('q', 's') | catch | echo v:exception | endtry
try | echo maparg('q', 'o') | catch | echo v:exception | endtry
try | echo maparg('q', 'l') | catch | echo v:exception | endtry
try | echo maparg('q', 't') | catch | echo v:exception | endtry
try | echo maparg('q', '!') | catch | echo v:exception | endtry
try | echo maparg('q', 'z') | catch | echo v:exception | endtry
try | echo maparg('q', 'nv') | catch | echo v:exception | endtry
try | echo maparg('q', 'no') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 's') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 't') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '!') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 's') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'no') | catch | echo v:exception | endtry
try | echo maparg('w', '') | catch | echo v:exception | endtry
try | echo maparg('w', 'n') | catch | echo v:exception | endtry
try | echo maparg('w', 'i') | catch | echo v:exception | endtry
try | echo maparg('w', 'c') | catch | echo v:exception | endtry
try | echo maparg('w', 'v') | catch | echo v:exception | endtry
try | echo maparg('w', 'x') | catch | echo v:exception | endtry
try | echo maparg('w', 's') | catch | echo v:exception | endtry
try | echo maparg('w', 'o') | catch | echo v:exception | endtry
try | echo maparg('w', 'l') | catch | echo v:exception | endtry
try | echo maparg('w', 't') | catch | echo v:exception | endtry
try | echo maparg('w', '!') | catch | echo v:exception | endtry
try | echo maparg('w', 'z') | catch | echo v:exception | endtry
try | echo maparg('w', 'nv') | catch | echo v:exception | endtry
try | echo maparg('w', 'no') | catch | echo v:exception | endtry
try | echo maparg('i', '') | catch | echo v:exception | endtry
try | echo maparg('i', 'n') | catch | echo v:exception | endtry
try | echo maparg('i', 'i') | catch | echo v:exception | endtry
try | echo maparg('i', 'c') | catch | echo v:exception | endtry
try | echo maparg('i', 'v') | catch | echo v:exception | endtry
try | echo maparg('i', 'x') | catch | echo v:exception | endtry
try | echo maparg('i', 's') | catch | echo v:exception | endtry
try | echo maparg('i', 'o') | catch | echo v:exception | endtry
try | echo maparg('i', 'l') | catch | echo v:exception | endtry
try | echo maparg('i', 't') | catch | echo v:exception | endtry
try | echo maparg('i', '!') | catch | echo v:exception | endtry
try | echo maparg('i', 'z') | catch | echo v:exception | endtry
try | echo maparg('i', 'nv') | catch | echo v:exception | endtry
try | echo maparg('i', 'no') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('a', '') | catch | echo v:exception | endtry
try | echo maparg('a', 'n') | catch | echo v:exception | endtry
try | echo maparg('a', 'i') | catch | echo v:exception | endtry
try | echo maparg('a', 'c') | catch | echo v:exception | endtry
try | echo maparg('a', 'v') | catch | echo v:exception | endtry
try | echo maparg('a', 'x') | catch | echo v:exception | endtry
try | echo maparg('a', 's') | catch | echo v:exception | endtry
try | echo maparg('a', 'o') | catch | echo v:exception | endtry
try | echo maparg('a', 'l') | catch | echo v:exception | endtry
try | echo maparg('a', 't') | catch | echo v:exception | endtry
try | echo maparg('a', '!') | catch | echo v:exception | endtry
try | echo maparg('a', 'z') | catch | echo v:exception | endtry
try | echo maparg('a', 'nv') | catch | echo v:exception | endtry
try | echo maparg('a', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'no') | catch | echo v:exception | endtry
try | echo maparg('x', '') | catch | echo v:exception | endtry
try | echo maparg('x', 'n') | catch | echo v:exception | endtry
try | echo maparg('x', 'i') | catch | echo v:exception | endtry
try | echo maparg('x', 'c') | catch | echo v:exception | endtry
try | echo maparg('x', 'v') | catch | echo v:exception | endtry
try | echo maparg('x', 'x') | catch | echo v:exception | endtry
try | echo maparg('x', 's') | catch | echo v:exception | endtry
try | echo maparg('x', 'o') | catch | echo v:exception | endtry
try | echo maparg('x', 'l') | catch | echo v:exception | endtry
try | echo maparg('x', 't') | catch | echo v:exception | endtry
try | echo maparg('x', '!') | catch | echo v:exception | endtry
try | echo maparg('x', 'z') | catch | echo v:exception | endtry
try | echo maparg('x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('x', 'no') | catch | echo v:exception | endtry
try | echo maparg('', '') | catch | echo v:exception | endtry
try | echo maparg('', 'n') | catch | echo v:exception | endtry
try | echo maparg('', 'i') | catch | echo v:exception | endtry
try | echo maparg('', 'c') | catch | echo v:exception | endtry
try | echo maparg('', 'v') | catch | echo v:exception | endtry
try | echo maparg('', 'x') | catch | echo v:exception | endtry
try | echo maparg('', 's') | catch | echo v:exception | endtry
try | echo maparg('', 'o') | catch | echo v:exception | endtry
try | echo maparg('', 'l') | catch | echo v:exception | endtry
try | echo maparg('', 't') | catch | echo v:exception | endtry
try | echo maparg('', '!') | catch | echo v:exception | endtry
try | echo maparg('', 'z') | catch | echo v:exception | endtry
try | echo maparg('', 'nv') | catch | echo v:exception | endtry
try | echo maparg('', 'no') | catch | echo v:exception | endtry
try | echo maparg('^A', '') | catch | echo v:exception | endtry
try | echo maparg('^A', 'n') | catch | echo v:exception | endtry
try | echo maparg('^A', 'i') | catch | echo v:exception | endtry
try | echo maparg('^A', 'c') | catch | echo v:exception | endtry
try | echo maparg('^A', 'v') | catch | echo v:exception | endtry
try | echo maparg('^A', 'x') | catch | echo v:exception | endtry
try | echo maparg('^A', 's') | catch | echo v:exception | endtry
try | echo maparg('^A', 'o') | catch | echo v:exception | endtry
try | echo maparg('^A', 'l') | catch | echo v:exception | endtry
try | echo maparg('^A', 't') | catch | echo v:exception | endtry
try | echo maparg('^A', '!') | catch | echo v:exception | endtry
try | echo maparg('^A', 'z') | catch | echo v:exception | endtry
try | echo maparg('^A', 'nv') | catch | echo v:exception | endtry
try | echo maparg('^A', 'no') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 's') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 't') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '!') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'no') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | xnoremap <script> w b| catch | echo v:exception | endtry
try | echo F(maparg('ab', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '!', 0, 1)) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | xnoremap <script> w b| catch | echo v:exception | endtry
try | echo mapcheck('a', '') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('a', 't') | catch | echo v:exception | endtry
try | echo mapcheck('a', '!') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 't') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '!') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 't') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('q', '') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('q', 't') | catch | echo v:exception | endtry
try | echo mapcheck('q', '!') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 't') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('w', '') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('w', 't') | catch | echo v:exception | endtry
try | echo mapcheck('w', '!') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 't') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '!') | catch | echo v:exception | endtry
try | echo mapcheck('i', '') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('i', 't') | catch | echo v:exception | endtry
try | echo mapcheck('i', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('x', '') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '!') | catch | echo v:exception | endtry
try | echo mapcheck('', '') | catch | echo v:exception | endtry
try | echo mapcheck('', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('', 't') | catch | echo v:exception | endtry
try | echo mapcheck('', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '!') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | xnoremap <script> w b| catch | echo v:exception | endtry
try | echo hasmapto('', '') | catch | echo v:exception | endtry
try | echo hasmapto('', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('', 's') | catch | echo v:exception | endtry
try | echo hasmapto('', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('', 't') | catch | echo v:exception | endtry
try | echo hasmapto('', '!') | catch | echo v:exception | endtry
try | echo hasmapto('', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('x', '') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('x', 's') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('x', 't') | catch | echo v:exception | endtry
try | echo hasmapto('x', '!') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('y', '') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('y', 's') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('y', 't') | catch | echo v:exception | endtry
try | echo hasmapto('y', '!') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('f', '') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('f', 's') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('f', 't') | catch | echo v:exception | endtry
try | echo hasmapto('f', '!') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 's') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 't') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '!') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('=', '') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('=', 's') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('=', 't') | catch | echo v:exception | endtry
try | echo hasmapto('=', '!') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('b', '') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('b', 's') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('b', 't') | catch | echo v:exception | endtry
try | echo hasmapto('b', '!') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('w', '') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('w', 's') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('w', 't') | catch | echo v:exception | endtry
try | echo hasmapto('w', '!') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'ic') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | xnoremap <script> w b| catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs . v:val.mode . v:val.buffer') | catch | echo v:exception | endtry
try | echo maplist(1) | catch | echo v:exception | endtry
try | echo len(maplist()) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | onoremap i <Plug>(x)| catch | echo v:exception | endtry
try | echo maparg('ab', '') | catch | echo v:exception | endtry
try | echo maparg('ab', 'n') | catch | echo v:exception | endtry
try | echo maparg('ab', 'i') | catch | echo v:exception | endtry
try | echo maparg('ab', 'c') | catch | echo v:exception | endtry
try | echo maparg('ab', 'v') | catch | echo v:exception | endtry
try | echo maparg('ab', 'x') | catch | echo v:exception | endtry
try | echo maparg('ab', 's') | catch | echo v:exception | endtry
try | echo maparg('ab', 'o') | catch | echo v:exception | endtry
try | echo maparg('ab', 'l') | catch | echo v:exception | endtry
try | echo maparg('ab', 't') | catch | echo v:exception | endtry
try | echo maparg('ab', '!') | catch | echo v:exception | endtry
try | echo maparg('ab', 'z') | catch | echo v:exception | endtry
try | echo maparg('ab', 'nv') | catch | echo v:exception | endtry
try | echo maparg('ab', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('\x', '') | catch | echo v:exception | endtry
try | echo maparg('\x', 'n') | catch | echo v:exception | endtry
try | echo maparg('\x', 'i') | catch | echo v:exception | endtry
try | echo maparg('\x', 'c') | catch | echo v:exception | endtry
try | echo maparg('\x', 'v') | catch | echo v:exception | endtry
try | echo maparg('\x', 'x') | catch | echo v:exception | endtry
try | echo maparg('\x', 's') | catch | echo v:exception | endtry
try | echo maparg('\x', 'o') | catch | echo v:exception | endtry
try | echo maparg('\x', 'l') | catch | echo v:exception | endtry
try | echo maparg('\x', 't') | catch | echo v:exception | endtry
try | echo maparg('\x', '!') | catch | echo v:exception | endtry
try | echo maparg('\x', 'z') | catch | echo v:exception | endtry
try | echo maparg('\x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('\x', 'no') | catch | echo v:exception | endtry
try | echo maparg('q', '') | catch | echo v:exception | endtry
try | echo maparg('q', 'n') | catch | echo v:exception | endtry
try | echo maparg('q', 'i') | catch | echo v:exception | endtry
try | echo maparg('q', 'c') | catch | echo v:exception | endtry
try | echo maparg('q', 'v') | catch | echo v:exception | endtry
try | echo maparg('q', 'x') | catch | echo v:exception | endtry
try | echo maparg('q', 's') | catch | echo v:exception | endtry
try | echo maparg('q', 'o') | catch | echo v:exception | endtry
try | echo maparg('q', 'l') | catch | echo v:exception | endtry
try | echo maparg('q', 't') | catch | echo v:exception | endtry
try | echo maparg('q', '!') | catch | echo v:exception | endtry
try | echo maparg('q', 'z') | catch | echo v:exception | endtry
try | echo maparg('q', 'nv') | catch | echo v:exception | endtry
try | echo maparg('q', 'no') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 's') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 't') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '!') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 's') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'no') | catch | echo v:exception | endtry
try | echo maparg('w', '') | catch | echo v:exception | endtry
try | echo maparg('w', 'n') | catch | echo v:exception | endtry
try | echo maparg('w', 'i') | catch | echo v:exception | endtry
try | echo maparg('w', 'c') | catch | echo v:exception | endtry
try | echo maparg('w', 'v') | catch | echo v:exception | endtry
try | echo maparg('w', 'x') | catch | echo v:exception | endtry
try | echo maparg('w', 's') | catch | echo v:exception | endtry
try | echo maparg('w', 'o') | catch | echo v:exception | endtry
try | echo maparg('w', 'l') | catch | echo v:exception | endtry
try | echo maparg('w', 't') | catch | echo v:exception | endtry
try | echo maparg('w', '!') | catch | echo v:exception | endtry
try | echo maparg('w', 'z') | catch | echo v:exception | endtry
try | echo maparg('w', 'nv') | catch | echo v:exception | endtry
try | echo maparg('w', 'no') | catch | echo v:exception | endtry
try | echo maparg('i', '') | catch | echo v:exception | endtry
try | echo maparg('i', 'n') | catch | echo v:exception | endtry
try | echo maparg('i', 'i') | catch | echo v:exception | endtry
try | echo maparg('i', 'c') | catch | echo v:exception | endtry
try | echo maparg('i', 'v') | catch | echo v:exception | endtry
try | echo maparg('i', 'x') | catch | echo v:exception | endtry
try | echo maparg('i', 's') | catch | echo v:exception | endtry
try | echo maparg('i', 'o') | catch | echo v:exception | endtry
try | echo maparg('i', 'l') | catch | echo v:exception | endtry
try | echo maparg('i', 't') | catch | echo v:exception | endtry
try | echo maparg('i', '!') | catch | echo v:exception | endtry
try | echo maparg('i', 'z') | catch | echo v:exception | endtry
try | echo maparg('i', 'nv') | catch | echo v:exception | endtry
try | echo maparg('i', 'no') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('a', '') | catch | echo v:exception | endtry
try | echo maparg('a', 'n') | catch | echo v:exception | endtry
try | echo maparg('a', 'i') | catch | echo v:exception | endtry
try | echo maparg('a', 'c') | catch | echo v:exception | endtry
try | echo maparg('a', 'v') | catch | echo v:exception | endtry
try | echo maparg('a', 'x') | catch | echo v:exception | endtry
try | echo maparg('a', 's') | catch | echo v:exception | endtry
try | echo maparg('a', 'o') | catch | echo v:exception | endtry
try | echo maparg('a', 'l') | catch | echo v:exception | endtry
try | echo maparg('a', 't') | catch | echo v:exception | endtry
try | echo maparg('a', '!') | catch | echo v:exception | endtry
try | echo maparg('a', 'z') | catch | echo v:exception | endtry
try | echo maparg('a', 'nv') | catch | echo v:exception | endtry
try | echo maparg('a', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'no') | catch | echo v:exception | endtry
try | echo maparg('x', '') | catch | echo v:exception | endtry
try | echo maparg('x', 'n') | catch | echo v:exception | endtry
try | echo maparg('x', 'i') | catch | echo v:exception | endtry
try | echo maparg('x', 'c') | catch | echo v:exception | endtry
try | echo maparg('x', 'v') | catch | echo v:exception | endtry
try | echo maparg('x', 'x') | catch | echo v:exception | endtry
try | echo maparg('x', 's') | catch | echo v:exception | endtry
try | echo maparg('x', 'o') | catch | echo v:exception | endtry
try | echo maparg('x', 'l') | catch | echo v:exception | endtry
try | echo maparg('x', 't') | catch | echo v:exception | endtry
try | echo maparg('x', '!') | catch | echo v:exception | endtry
try | echo maparg('x', 'z') | catch | echo v:exception | endtry
try | echo maparg('x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('x', 'no') | catch | echo v:exception | endtry
try | echo maparg('', '') | catch | echo v:exception | endtry
try | echo maparg('', 'n') | catch | echo v:exception | endtry
try | echo maparg('', 'i') | catch | echo v:exception | endtry
try | echo maparg('', 'c') | catch | echo v:exception | endtry
try | echo maparg('', 'v') | catch | echo v:exception | endtry
try | echo maparg('', 'x') | catch | echo v:exception | endtry
try | echo maparg('', 's') | catch | echo v:exception | endtry
try | echo maparg('', 'o') | catch | echo v:exception | endtry
try | echo maparg('', 'l') | catch | echo v:exception | endtry
try | echo maparg('', 't') | catch | echo v:exception | endtry
try | echo maparg('', '!') | catch | echo v:exception | endtry
try | echo maparg('', 'z') | catch | echo v:exception | endtry
try | echo maparg('', 'nv') | catch | echo v:exception | endtry
try | echo maparg('', 'no') | catch | echo v:exception | endtry
try | echo maparg('^A', '') | catch | echo v:exception | endtry
try | echo maparg('^A', 'n') | catch | echo v:exception | endtry
try | echo maparg('^A', 'i') | catch | echo v:exception | endtry
try | echo maparg('^A', 'c') | catch | echo v:exception | endtry
try | echo maparg('^A', 'v') | catch | echo v:exception | endtry
try | echo maparg('^A', 'x') | catch | echo v:exception | endtry
try | echo maparg('^A', 's') | catch | echo v:exception | endtry
try | echo maparg('^A', 'o') | catch | echo v:exception | endtry
try | echo maparg('^A', 'l') | catch | echo v:exception | endtry
try | echo maparg('^A', 't') | catch | echo v:exception | endtry
try | echo maparg('^A', '!') | catch | echo v:exception | endtry
try | echo maparg('^A', 'z') | catch | echo v:exception | endtry
try | echo maparg('^A', 'nv') | catch | echo v:exception | endtry
try | echo maparg('^A', 'no') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 's') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 't') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '!') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'no') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | onoremap i <Plug>(x)| catch | echo v:exception | endtry
try | echo F(maparg('ab', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '!', 0, 1)) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | onoremap i <Plug>(x)| catch | echo v:exception | endtry
try | echo mapcheck('a', '') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('a', 't') | catch | echo v:exception | endtry
try | echo mapcheck('a', '!') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 't') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '!') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 't') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('q', '') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('q', 't') | catch | echo v:exception | endtry
try | echo mapcheck('q', '!') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 't') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('w', '') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('w', 't') | catch | echo v:exception | endtry
try | echo mapcheck('w', '!') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 't') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '!') | catch | echo v:exception | endtry
try | echo mapcheck('i', '') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('i', 't') | catch | echo v:exception | endtry
try | echo mapcheck('i', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('x', '') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '!') | catch | echo v:exception | endtry
try | echo mapcheck('', '') | catch | echo v:exception | endtry
try | echo mapcheck('', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('', 't') | catch | echo v:exception | endtry
try | echo mapcheck('', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '!') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | onoremap i <Plug>(x)| catch | echo v:exception | endtry
try | echo hasmapto('', '') | catch | echo v:exception | endtry
try | echo hasmapto('', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('', 's') | catch | echo v:exception | endtry
try | echo hasmapto('', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('', 't') | catch | echo v:exception | endtry
try | echo hasmapto('', '!') | catch | echo v:exception | endtry
try | echo hasmapto('', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('x', '') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('x', 's') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('x', 't') | catch | echo v:exception | endtry
try | echo hasmapto('x', '!') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('y', '') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('y', 's') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('y', 't') | catch | echo v:exception | endtry
try | echo hasmapto('y', '!') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('f', '') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('f', 's') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('f', 't') | catch | echo v:exception | endtry
try | echo hasmapto('f', '!') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 's') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 't') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '!') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('=', '') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('=', 's') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('=', 't') | catch | echo v:exception | endtry
try | echo hasmapto('=', '!') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('b', '') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('b', 's') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('b', 't') | catch | echo v:exception | endtry
try | echo hasmapto('b', '!') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('w', '') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('w', 's') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('w', 't') | catch | echo v:exception | endtry
try | echo hasmapto('w', '!') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'ic') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | onoremap i <Plug>(x)| catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs . v:val.mode . v:val.buffer') | catch | echo v:exception | endtry
try | echo maplist(1) | catch | echo v:exception | endtry
try | echo len(maplist()) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | snoremap <M-a> <Esc>| catch | echo v:exception | endtry
try | echo maparg('ab', '') | catch | echo v:exception | endtry
try | echo maparg('ab', 'n') | catch | echo v:exception | endtry
try | echo maparg('ab', 'i') | catch | echo v:exception | endtry
try | echo maparg('ab', 'c') | catch | echo v:exception | endtry
try | echo maparg('ab', 'v') | catch | echo v:exception | endtry
try | echo maparg('ab', 'x') | catch | echo v:exception | endtry
try | echo maparg('ab', 's') | catch | echo v:exception | endtry
try | echo maparg('ab', 'o') | catch | echo v:exception | endtry
try | echo maparg('ab', 'l') | catch | echo v:exception | endtry
try | echo maparg('ab', 't') | catch | echo v:exception | endtry
try | echo maparg('ab', '!') | catch | echo v:exception | endtry
try | echo maparg('ab', 'z') | catch | echo v:exception | endtry
try | echo maparg('ab', 'nv') | catch | echo v:exception | endtry
try | echo maparg('ab', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('\x', '') | catch | echo v:exception | endtry
try | echo maparg('\x', 'n') | catch | echo v:exception | endtry
try | echo maparg('\x', 'i') | catch | echo v:exception | endtry
try | echo maparg('\x', 'c') | catch | echo v:exception | endtry
try | echo maparg('\x', 'v') | catch | echo v:exception | endtry
try | echo maparg('\x', 'x') | catch | echo v:exception | endtry
try | echo maparg('\x', 's') | catch | echo v:exception | endtry
try | echo maparg('\x', 'o') | catch | echo v:exception | endtry
try | echo maparg('\x', 'l') | catch | echo v:exception | endtry
try | echo maparg('\x', 't') | catch | echo v:exception | endtry
try | echo maparg('\x', '!') | catch | echo v:exception | endtry
try | echo maparg('\x', 'z') | catch | echo v:exception | endtry
try | echo maparg('\x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('\x', 'no') | catch | echo v:exception | endtry
try | echo maparg('q', '') | catch | echo v:exception | endtry
try | echo maparg('q', 'n') | catch | echo v:exception | endtry
try | echo maparg('q', 'i') | catch | echo v:exception | endtry
try | echo maparg('q', 'c') | catch | echo v:exception | endtry
try | echo maparg('q', 'v') | catch | echo v:exception | endtry
try | echo maparg('q', 'x') | catch | echo v:exception | endtry
try | echo maparg('q', 's') | catch | echo v:exception | endtry
try | echo maparg('q', 'o') | catch | echo v:exception | endtry
try | echo maparg('q', 'l') | catch | echo v:exception | endtry
try | echo maparg('q', 't') | catch | echo v:exception | endtry
try | echo maparg('q', '!') | catch | echo v:exception | endtry
try | echo maparg('q', 'z') | catch | echo v:exception | endtry
try | echo maparg('q', 'nv') | catch | echo v:exception | endtry
try | echo maparg('q', 'no') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 's') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 't') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '!') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 's') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'no') | catch | echo v:exception | endtry
try | echo maparg('w', '') | catch | echo v:exception | endtry
try | echo maparg('w', 'n') | catch | echo v:exception | endtry
try | echo maparg('w', 'i') | catch | echo v:exception | endtry
try | echo maparg('w', 'c') | catch | echo v:exception | endtry
try | echo maparg('w', 'v') | catch | echo v:exception | endtry
try | echo maparg('w', 'x') | catch | echo v:exception | endtry
try | echo maparg('w', 's') | catch | echo v:exception | endtry
try | echo maparg('w', 'o') | catch | echo v:exception | endtry
try | echo maparg('w', 'l') | catch | echo v:exception | endtry
try | echo maparg('w', 't') | catch | echo v:exception | endtry
try | echo maparg('w', '!') | catch | echo v:exception | endtry
try | echo maparg('w', 'z') | catch | echo v:exception | endtry
try | echo maparg('w', 'nv') | catch | echo v:exception | endtry
try | echo maparg('w', 'no') | catch | echo v:exception | endtry
try | echo maparg('i', '') | catch | echo v:exception | endtry
try | echo maparg('i', 'n') | catch | echo v:exception | endtry
try | echo maparg('i', 'i') | catch | echo v:exception | endtry
try | echo maparg('i', 'c') | catch | echo v:exception | endtry
try | echo maparg('i', 'v') | catch | echo v:exception | endtry
try | echo maparg('i', 'x') | catch | echo v:exception | endtry
try | echo maparg('i', 's') | catch | echo v:exception | endtry
try | echo maparg('i', 'o') | catch | echo v:exception | endtry
try | echo maparg('i', 'l') | catch | echo v:exception | endtry
try | echo maparg('i', 't') | catch | echo v:exception | endtry
try | echo maparg('i', '!') | catch | echo v:exception | endtry
try | echo maparg('i', 'z') | catch | echo v:exception | endtry
try | echo maparg('i', 'nv') | catch | echo v:exception | endtry
try | echo maparg('i', 'no') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('a', '') | catch | echo v:exception | endtry
try | echo maparg('a', 'n') | catch | echo v:exception | endtry
try | echo maparg('a', 'i') | catch | echo v:exception | endtry
try | echo maparg('a', 'c') | catch | echo v:exception | endtry
try | echo maparg('a', 'v') | catch | echo v:exception | endtry
try | echo maparg('a', 'x') | catch | echo v:exception | endtry
try | echo maparg('a', 's') | catch | echo v:exception | endtry
try | echo maparg('a', 'o') | catch | echo v:exception | endtry
try | echo maparg('a', 'l') | catch | echo v:exception | endtry
try | echo maparg('a', 't') | catch | echo v:exception | endtry
try | echo maparg('a', '!') | catch | echo v:exception | endtry
try | echo maparg('a', 'z') | catch | echo v:exception | endtry
try | echo maparg('a', 'nv') | catch | echo v:exception | endtry
try | echo maparg('a', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'no') | catch | echo v:exception | endtry
try | echo maparg('x', '') | catch | echo v:exception | endtry
try | echo maparg('x', 'n') | catch | echo v:exception | endtry
try | echo maparg('x', 'i') | catch | echo v:exception | endtry
try | echo maparg('x', 'c') | catch | echo v:exception | endtry
try | echo maparg('x', 'v') | catch | echo v:exception | endtry
try | echo maparg('x', 'x') | catch | echo v:exception | endtry
try | echo maparg('x', 's') | catch | echo v:exception | endtry
try | echo maparg('x', 'o') | catch | echo v:exception | endtry
try | echo maparg('x', 'l') | catch | echo v:exception | endtry
try | echo maparg('x', 't') | catch | echo v:exception | endtry
try | echo maparg('x', '!') | catch | echo v:exception | endtry
try | echo maparg('x', 'z') | catch | echo v:exception | endtry
try | echo maparg('x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('x', 'no') | catch | echo v:exception | endtry
try | echo maparg('', '') | catch | echo v:exception | endtry
try | echo maparg('', 'n') | catch | echo v:exception | endtry
try | echo maparg('', 'i') | catch | echo v:exception | endtry
try | echo maparg('', 'c') | catch | echo v:exception | endtry
try | echo maparg('', 'v') | catch | echo v:exception | endtry
try | echo maparg('', 'x') | catch | echo v:exception | endtry
try | echo maparg('', 's') | catch | echo v:exception | endtry
try | echo maparg('', 'o') | catch | echo v:exception | endtry
try | echo maparg('', 'l') | catch | echo v:exception | endtry
try | echo maparg('', 't') | catch | echo v:exception | endtry
try | echo maparg('', '!') | catch | echo v:exception | endtry
try | echo maparg('', 'z') | catch | echo v:exception | endtry
try | echo maparg('', 'nv') | catch | echo v:exception | endtry
try | echo maparg('', 'no') | catch | echo v:exception | endtry
try | echo maparg('^A', '') | catch | echo v:exception | endtry
try | echo maparg('^A', 'n') | catch | echo v:exception | endtry
try | echo maparg('^A', 'i') | catch | echo v:exception | endtry
try | echo maparg('^A', 'c') | catch | echo v:exception | endtry
try | echo maparg('^A', 'v') | catch | echo v:exception | endtry
try | echo maparg('^A', 'x') | catch | echo v:exception | endtry
try | echo maparg('^A', 's') | catch | echo v:exception | endtry
try | echo maparg('^A', 'o') | catch | echo v:exception | endtry
try | echo maparg('^A', 'l') | catch | echo v:exception | endtry
try | echo maparg('^A', 't') | catch | echo v:exception | endtry
try | echo maparg('^A', '!') | catch | echo v:exception | endtry
try | echo maparg('^A', 'z') | catch | echo v:exception | endtry
try | echo maparg('^A', 'nv') | catch | echo v:exception | endtry
try | echo maparg('^A', 'no') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 's') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 't') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '!') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'no') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | snoremap <M-a> <Esc>| catch | echo v:exception | endtry
try | echo F(maparg('ab', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '!', 0, 1)) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | snoremap <M-a> <Esc>| catch | echo v:exception | endtry
try | echo mapcheck('a', '') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('a', 't') | catch | echo v:exception | endtry
try | echo mapcheck('a', '!') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 't') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '!') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 't') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('q', '') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('q', 't') | catch | echo v:exception | endtry
try | echo mapcheck('q', '!') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 't') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('w', '') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('w', 't') | catch | echo v:exception | endtry
try | echo mapcheck('w', '!') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 't') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '!') | catch | echo v:exception | endtry
try | echo mapcheck('i', '') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('i', 't') | catch | echo v:exception | endtry
try | echo mapcheck('i', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('x', '') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '!') | catch | echo v:exception | endtry
try | echo mapcheck('', '') | catch | echo v:exception | endtry
try | echo mapcheck('', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('', 't') | catch | echo v:exception | endtry
try | echo mapcheck('', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '!') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | snoremap <M-a> <Esc>| catch | echo v:exception | endtry
try | echo hasmapto('', '') | catch | echo v:exception | endtry
try | echo hasmapto('', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('', 's') | catch | echo v:exception | endtry
try | echo hasmapto('', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('', 't') | catch | echo v:exception | endtry
try | echo hasmapto('', '!') | catch | echo v:exception | endtry
try | echo hasmapto('', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('x', '') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('x', 's') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('x', 't') | catch | echo v:exception | endtry
try | echo hasmapto('x', '!') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('y', '') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('y', 's') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('y', 't') | catch | echo v:exception | endtry
try | echo hasmapto('y', '!') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('f', '') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('f', 's') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('f', 't') | catch | echo v:exception | endtry
try | echo hasmapto('f', '!') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 's') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 't') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '!') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('=', '') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('=', 's') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('=', 't') | catch | echo v:exception | endtry
try | echo hasmapto('=', '!') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('b', '') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('b', 's') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('b', 't') | catch | echo v:exception | endtry
try | echo hasmapto('b', '!') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('w', '') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('w', 's') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('w', 't') | catch | echo v:exception | endtry
try | echo hasmapto('w', '!') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'ic') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | snoremap <M-a> <Esc>| catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs . v:val.mode . v:val.buffer') | catch | echo v:exception | endtry
try | echo maplist(1) | catch | echo v:exception | endtry
try | echo len(maplist()) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | lnoremap a b| catch | echo v:exception | endtry
try | echo maparg('ab', '') | catch | echo v:exception | endtry
try | echo maparg('ab', 'n') | catch | echo v:exception | endtry
try | echo maparg('ab', 'i') | catch | echo v:exception | endtry
try | echo maparg('ab', 'c') | catch | echo v:exception | endtry
try | echo maparg('ab', 'v') | catch | echo v:exception | endtry
try | echo maparg('ab', 'x') | catch | echo v:exception | endtry
try | echo maparg('ab', 's') | catch | echo v:exception | endtry
try | echo maparg('ab', 'o') | catch | echo v:exception | endtry
try | echo maparg('ab', 'l') | catch | echo v:exception | endtry
try | echo maparg('ab', 't') | catch | echo v:exception | endtry
try | echo maparg('ab', '!') | catch | echo v:exception | endtry
try | echo maparg('ab', 'z') | catch | echo v:exception | endtry
try | echo maparg('ab', 'nv') | catch | echo v:exception | endtry
try | echo maparg('ab', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('\x', '') | catch | echo v:exception | endtry
try | echo maparg('\x', 'n') | catch | echo v:exception | endtry
try | echo maparg('\x', 'i') | catch | echo v:exception | endtry
try | echo maparg('\x', 'c') | catch | echo v:exception | endtry
try | echo maparg('\x', 'v') | catch | echo v:exception | endtry
try | echo maparg('\x', 'x') | catch | echo v:exception | endtry
try | echo maparg('\x', 's') | catch | echo v:exception | endtry
try | echo maparg('\x', 'o') | catch | echo v:exception | endtry
try | echo maparg('\x', 'l') | catch | echo v:exception | endtry
try | echo maparg('\x', 't') | catch | echo v:exception | endtry
try | echo maparg('\x', '!') | catch | echo v:exception | endtry
try | echo maparg('\x', 'z') | catch | echo v:exception | endtry
try | echo maparg('\x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('\x', 'no') | catch | echo v:exception | endtry
try | echo maparg('q', '') | catch | echo v:exception | endtry
try | echo maparg('q', 'n') | catch | echo v:exception | endtry
try | echo maparg('q', 'i') | catch | echo v:exception | endtry
try | echo maparg('q', 'c') | catch | echo v:exception | endtry
try | echo maparg('q', 'v') | catch | echo v:exception | endtry
try | echo maparg('q', 'x') | catch | echo v:exception | endtry
try | echo maparg('q', 's') | catch | echo v:exception | endtry
try | echo maparg('q', 'o') | catch | echo v:exception | endtry
try | echo maparg('q', 'l') | catch | echo v:exception | endtry
try | echo maparg('q', 't') | catch | echo v:exception | endtry
try | echo maparg('q', '!') | catch | echo v:exception | endtry
try | echo maparg('q', 'z') | catch | echo v:exception | endtry
try | echo maparg('q', 'nv') | catch | echo v:exception | endtry
try | echo maparg('q', 'no') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 's') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 't') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '!') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 's') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'no') | catch | echo v:exception | endtry
try | echo maparg('w', '') | catch | echo v:exception | endtry
try | echo maparg('w', 'n') | catch | echo v:exception | endtry
try | echo maparg('w', 'i') | catch | echo v:exception | endtry
try | echo maparg('w', 'c') | catch | echo v:exception | endtry
try | echo maparg('w', 'v') | catch | echo v:exception | endtry
try | echo maparg('w', 'x') | catch | echo v:exception | endtry
try | echo maparg('w', 's') | catch | echo v:exception | endtry
try | echo maparg('w', 'o') | catch | echo v:exception | endtry
try | echo maparg('w', 'l') | catch | echo v:exception | endtry
try | echo maparg('w', 't') | catch | echo v:exception | endtry
try | echo maparg('w', '!') | catch | echo v:exception | endtry
try | echo maparg('w', 'z') | catch | echo v:exception | endtry
try | echo maparg('w', 'nv') | catch | echo v:exception | endtry
try | echo maparg('w', 'no') | catch | echo v:exception | endtry
try | echo maparg('i', '') | catch | echo v:exception | endtry
try | echo maparg('i', 'n') | catch | echo v:exception | endtry
try | echo maparg('i', 'i') | catch | echo v:exception | endtry
try | echo maparg('i', 'c') | catch | echo v:exception | endtry
try | echo maparg('i', 'v') | catch | echo v:exception | endtry
try | echo maparg('i', 'x') | catch | echo v:exception | endtry
try | echo maparg('i', 's') | catch | echo v:exception | endtry
try | echo maparg('i', 'o') | catch | echo v:exception | endtry
try | echo maparg('i', 'l') | catch | echo v:exception | endtry
try | echo maparg('i', 't') | catch | echo v:exception | endtry
try | echo maparg('i', '!') | catch | echo v:exception | endtry
try | echo maparg('i', 'z') | catch | echo v:exception | endtry
try | echo maparg('i', 'nv') | catch | echo v:exception | endtry
try | echo maparg('i', 'no') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('a', '') | catch | echo v:exception | endtry
try | echo maparg('a', 'n') | catch | echo v:exception | endtry
try | echo maparg('a', 'i') | catch | echo v:exception | endtry
try | echo maparg('a', 'c') | catch | echo v:exception | endtry
try | echo maparg('a', 'v') | catch | echo v:exception | endtry
try | echo maparg('a', 'x') | catch | echo v:exception | endtry
try | echo maparg('a', 's') | catch | echo v:exception | endtry
try | echo maparg('a', 'o') | catch | echo v:exception | endtry
try | echo maparg('a', 'l') | catch | echo v:exception | endtry
try | echo maparg('a', 't') | catch | echo v:exception | endtry
try | echo maparg('a', '!') | catch | echo v:exception | endtry
try | echo maparg('a', 'z') | catch | echo v:exception | endtry
try | echo maparg('a', 'nv') | catch | echo v:exception | endtry
try | echo maparg('a', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'no') | catch | echo v:exception | endtry
try | echo maparg('x', '') | catch | echo v:exception | endtry
try | echo maparg('x', 'n') | catch | echo v:exception | endtry
try | echo maparg('x', 'i') | catch | echo v:exception | endtry
try | echo maparg('x', 'c') | catch | echo v:exception | endtry
try | echo maparg('x', 'v') | catch | echo v:exception | endtry
try | echo maparg('x', 'x') | catch | echo v:exception | endtry
try | echo maparg('x', 's') | catch | echo v:exception | endtry
try | echo maparg('x', 'o') | catch | echo v:exception | endtry
try | echo maparg('x', 'l') | catch | echo v:exception | endtry
try | echo maparg('x', 't') | catch | echo v:exception | endtry
try | echo maparg('x', '!') | catch | echo v:exception | endtry
try | echo maparg('x', 'z') | catch | echo v:exception | endtry
try | echo maparg('x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('x', 'no') | catch | echo v:exception | endtry
try | echo maparg('', '') | catch | echo v:exception | endtry
try | echo maparg('', 'n') | catch | echo v:exception | endtry
try | echo maparg('', 'i') | catch | echo v:exception | endtry
try | echo maparg('', 'c') | catch | echo v:exception | endtry
try | echo maparg('', 'v') | catch | echo v:exception | endtry
try | echo maparg('', 'x') | catch | echo v:exception | endtry
try | echo maparg('', 's') | catch | echo v:exception | endtry
try | echo maparg('', 'o') | catch | echo v:exception | endtry
try | echo maparg('', 'l') | catch | echo v:exception | endtry
try | echo maparg('', 't') | catch | echo v:exception | endtry
try | echo maparg('', '!') | catch | echo v:exception | endtry
try | echo maparg('', 'z') | catch | echo v:exception | endtry
try | echo maparg('', 'nv') | catch | echo v:exception | endtry
try | echo maparg('', 'no') | catch | echo v:exception | endtry
try | echo maparg('^A', '') | catch | echo v:exception | endtry
try | echo maparg('^A', 'n') | catch | echo v:exception | endtry
try | echo maparg('^A', 'i') | catch | echo v:exception | endtry
try | echo maparg('^A', 'c') | catch | echo v:exception | endtry
try | echo maparg('^A', 'v') | catch | echo v:exception | endtry
try | echo maparg('^A', 'x') | catch | echo v:exception | endtry
try | echo maparg('^A', 's') | catch | echo v:exception | endtry
try | echo maparg('^A', 'o') | catch | echo v:exception | endtry
try | echo maparg('^A', 'l') | catch | echo v:exception | endtry
try | echo maparg('^A', 't') | catch | echo v:exception | endtry
try | echo maparg('^A', '!') | catch | echo v:exception | endtry
try | echo maparg('^A', 'z') | catch | echo v:exception | endtry
try | echo maparg('^A', 'nv') | catch | echo v:exception | endtry
try | echo maparg('^A', 'no') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 's') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 't') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '!') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'no') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | lnoremap a b| catch | echo v:exception | endtry
try | echo F(maparg('ab', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '!', 0, 1)) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | lnoremap a b| catch | echo v:exception | endtry
try | echo mapcheck('a', '') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('a', 't') | catch | echo v:exception | endtry
try | echo mapcheck('a', '!') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 't') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '!') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 't') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('q', '') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('q', 't') | catch | echo v:exception | endtry
try | echo mapcheck('q', '!') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 't') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('w', '') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('w', 't') | catch | echo v:exception | endtry
try | echo mapcheck('w', '!') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 't') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '!') | catch | echo v:exception | endtry
try | echo mapcheck('i', '') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('i', 't') | catch | echo v:exception | endtry
try | echo mapcheck('i', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('x', '') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '!') | catch | echo v:exception | endtry
try | echo mapcheck('', '') | catch | echo v:exception | endtry
try | echo mapcheck('', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('', 't') | catch | echo v:exception | endtry
try | echo mapcheck('', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '!') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | lnoremap a b| catch | echo v:exception | endtry
try | echo hasmapto('', '') | catch | echo v:exception | endtry
try | echo hasmapto('', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('', 's') | catch | echo v:exception | endtry
try | echo hasmapto('', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('', 't') | catch | echo v:exception | endtry
try | echo hasmapto('', '!') | catch | echo v:exception | endtry
try | echo hasmapto('', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('x', '') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('x', 's') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('x', 't') | catch | echo v:exception | endtry
try | echo hasmapto('x', '!') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('y', '') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('y', 's') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('y', 't') | catch | echo v:exception | endtry
try | echo hasmapto('y', '!') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('f', '') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('f', 's') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('f', 't') | catch | echo v:exception | endtry
try | echo hasmapto('f', '!') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 's') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 't') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '!') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('=', '') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('=', 's') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('=', 't') | catch | echo v:exception | endtry
try | echo hasmapto('=', '!') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('b', '') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('b', 's') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('b', 't') | catch | echo v:exception | endtry
try | echo hasmapto('b', '!') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('w', '') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('w', 's') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('w', 't') | catch | echo v:exception | endtry
try | echo hasmapto('w', '!') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'ic') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | lnoremap a b| catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs . v:val.mode . v:val.buffer') | catch | echo v:exception | endtry
try | echo maplist(1) | catch | echo v:exception | endtry
try | echo len(maplist()) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | map! <C-b> <Left>| catch | echo v:exception | endtry
try | echo maparg('ab', '') | catch | echo v:exception | endtry
try | echo maparg('ab', 'n') | catch | echo v:exception | endtry
try | echo maparg('ab', 'i') | catch | echo v:exception | endtry
try | echo maparg('ab', 'c') | catch | echo v:exception | endtry
try | echo maparg('ab', 'v') | catch | echo v:exception | endtry
try | echo maparg('ab', 'x') | catch | echo v:exception | endtry
try | echo maparg('ab', 's') | catch | echo v:exception | endtry
try | echo maparg('ab', 'o') | catch | echo v:exception | endtry
try | echo maparg('ab', 'l') | catch | echo v:exception | endtry
try | echo maparg('ab', 't') | catch | echo v:exception | endtry
try | echo maparg('ab', '!') | catch | echo v:exception | endtry
try | echo maparg('ab', 'z') | catch | echo v:exception | endtry
try | echo maparg('ab', 'nv') | catch | echo v:exception | endtry
try | echo maparg('ab', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('\x', '') | catch | echo v:exception | endtry
try | echo maparg('\x', 'n') | catch | echo v:exception | endtry
try | echo maparg('\x', 'i') | catch | echo v:exception | endtry
try | echo maparg('\x', 'c') | catch | echo v:exception | endtry
try | echo maparg('\x', 'v') | catch | echo v:exception | endtry
try | echo maparg('\x', 'x') | catch | echo v:exception | endtry
try | echo maparg('\x', 's') | catch | echo v:exception | endtry
try | echo maparg('\x', 'o') | catch | echo v:exception | endtry
try | echo maparg('\x', 'l') | catch | echo v:exception | endtry
try | echo maparg('\x', 't') | catch | echo v:exception | endtry
try | echo maparg('\x', '!') | catch | echo v:exception | endtry
try | echo maparg('\x', 'z') | catch | echo v:exception | endtry
try | echo maparg('\x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('\x', 'no') | catch | echo v:exception | endtry
try | echo maparg('q', '') | catch | echo v:exception | endtry
try | echo maparg('q', 'n') | catch | echo v:exception | endtry
try | echo maparg('q', 'i') | catch | echo v:exception | endtry
try | echo maparg('q', 'c') | catch | echo v:exception | endtry
try | echo maparg('q', 'v') | catch | echo v:exception | endtry
try | echo maparg('q', 'x') | catch | echo v:exception | endtry
try | echo maparg('q', 's') | catch | echo v:exception | endtry
try | echo maparg('q', 'o') | catch | echo v:exception | endtry
try | echo maparg('q', 'l') | catch | echo v:exception | endtry
try | echo maparg('q', 't') | catch | echo v:exception | endtry
try | echo maparg('q', '!') | catch | echo v:exception | endtry
try | echo maparg('q', 'z') | catch | echo v:exception | endtry
try | echo maparg('q', 'nv') | catch | echo v:exception | endtry
try | echo maparg('q', 'no') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 's') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 't') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '!') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 's') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'no') | catch | echo v:exception | endtry
try | echo maparg('w', '') | catch | echo v:exception | endtry
try | echo maparg('w', 'n') | catch | echo v:exception | endtry
try | echo maparg('w', 'i') | catch | echo v:exception | endtry
try | echo maparg('w', 'c') | catch | echo v:exception | endtry
try | echo maparg('w', 'v') | catch | echo v:exception | endtry
try | echo maparg('w', 'x') | catch | echo v:exception | endtry
try | echo maparg('w', 's') | catch | echo v:exception | endtry
try | echo maparg('w', 'o') | catch | echo v:exception | endtry
try | echo maparg('w', 'l') | catch | echo v:exception | endtry
try | echo maparg('w', 't') | catch | echo v:exception | endtry
try | echo maparg('w', '!') | catch | echo v:exception | endtry
try | echo maparg('w', 'z') | catch | echo v:exception | endtry
try | echo maparg('w', 'nv') | catch | echo v:exception | endtry
try | echo maparg('w', 'no') | catch | echo v:exception | endtry
try | echo maparg('i', '') | catch | echo v:exception | endtry
try | echo maparg('i', 'n') | catch | echo v:exception | endtry
try | echo maparg('i', 'i') | catch | echo v:exception | endtry
try | echo maparg('i', 'c') | catch | echo v:exception | endtry
try | echo maparg('i', 'v') | catch | echo v:exception | endtry
try | echo maparg('i', 'x') | catch | echo v:exception | endtry
try | echo maparg('i', 's') | catch | echo v:exception | endtry
try | echo maparg('i', 'o') | catch | echo v:exception | endtry
try | echo maparg('i', 'l') | catch | echo v:exception | endtry
try | echo maparg('i', 't') | catch | echo v:exception | endtry
try | echo maparg('i', '!') | catch | echo v:exception | endtry
try | echo maparg('i', 'z') | catch | echo v:exception | endtry
try | echo maparg('i', 'nv') | catch | echo v:exception | endtry
try | echo maparg('i', 'no') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('a', '') | catch | echo v:exception | endtry
try | echo maparg('a', 'n') | catch | echo v:exception | endtry
try | echo maparg('a', 'i') | catch | echo v:exception | endtry
try | echo maparg('a', 'c') | catch | echo v:exception | endtry
try | echo maparg('a', 'v') | catch | echo v:exception | endtry
try | echo maparg('a', 'x') | catch | echo v:exception | endtry
try | echo maparg('a', 's') | catch | echo v:exception | endtry
try | echo maparg('a', 'o') | catch | echo v:exception | endtry
try | echo maparg('a', 'l') | catch | echo v:exception | endtry
try | echo maparg('a', 't') | catch | echo v:exception | endtry
try | echo maparg('a', '!') | catch | echo v:exception | endtry
try | echo maparg('a', 'z') | catch | echo v:exception | endtry
try | echo maparg('a', 'nv') | catch | echo v:exception | endtry
try | echo maparg('a', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'no') | catch | echo v:exception | endtry
try | echo maparg('x', '') | catch | echo v:exception | endtry
try | echo maparg('x', 'n') | catch | echo v:exception | endtry
try | echo maparg('x', 'i') | catch | echo v:exception | endtry
try | echo maparg('x', 'c') | catch | echo v:exception | endtry
try | echo maparg('x', 'v') | catch | echo v:exception | endtry
try | echo maparg('x', 'x') | catch | echo v:exception | endtry
try | echo maparg('x', 's') | catch | echo v:exception | endtry
try | echo maparg('x', 'o') | catch | echo v:exception | endtry
try | echo maparg('x', 'l') | catch | echo v:exception | endtry
try | echo maparg('x', 't') | catch | echo v:exception | endtry
try | echo maparg('x', '!') | catch | echo v:exception | endtry
try | echo maparg('x', 'z') | catch | echo v:exception | endtry
try | echo maparg('x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('x', 'no') | catch | echo v:exception | endtry
try | echo maparg('', '') | catch | echo v:exception | endtry
try | echo maparg('', 'n') | catch | echo v:exception | endtry
try | echo maparg('', 'i') | catch | echo v:exception | endtry
try | echo maparg('', 'c') | catch | echo v:exception | endtry
try | echo maparg('', 'v') | catch | echo v:exception | endtry
try | echo maparg('', 'x') | catch | echo v:exception | endtry
try | echo maparg('', 's') | catch | echo v:exception | endtry
try | echo maparg('', 'o') | catch | echo v:exception | endtry
try | echo maparg('', 'l') | catch | echo v:exception | endtry
try | echo maparg('', 't') | catch | echo v:exception | endtry
try | echo maparg('', '!') | catch | echo v:exception | endtry
try | echo maparg('', 'z') | catch | echo v:exception | endtry
try | echo maparg('', 'nv') | catch | echo v:exception | endtry
try | echo maparg('', 'no') | catch | echo v:exception | endtry
try | echo maparg('^A', '') | catch | echo v:exception | endtry
try | echo maparg('^A', 'n') | catch | echo v:exception | endtry
try | echo maparg('^A', 'i') | catch | echo v:exception | endtry
try | echo maparg('^A', 'c') | catch | echo v:exception | endtry
try | echo maparg('^A', 'v') | catch | echo v:exception | endtry
try | echo maparg('^A', 'x') | catch | echo v:exception | endtry
try | echo maparg('^A', 's') | catch | echo v:exception | endtry
try | echo maparg('^A', 'o') | catch | echo v:exception | endtry
try | echo maparg('^A', 'l') | catch | echo v:exception | endtry
try | echo maparg('^A', 't') | catch | echo v:exception | endtry
try | echo maparg('^A', '!') | catch | echo v:exception | endtry
try | echo maparg('^A', 'z') | catch | echo v:exception | endtry
try | echo maparg('^A', 'nv') | catch | echo v:exception | endtry
try | echo maparg('^A', 'no') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 's') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 't') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '!') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'no') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | map! <C-b> <Left>| catch | echo v:exception | endtry
try | echo F(maparg('ab', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '!', 0, 1)) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | map! <C-b> <Left>| catch | echo v:exception | endtry
try | echo mapcheck('a', '') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('a', 't') | catch | echo v:exception | endtry
try | echo mapcheck('a', '!') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 't') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '!') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 't') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('q', '') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('q', 't') | catch | echo v:exception | endtry
try | echo mapcheck('q', '!') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 't') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('w', '') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('w', 't') | catch | echo v:exception | endtry
try | echo mapcheck('w', '!') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 't') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '!') | catch | echo v:exception | endtry
try | echo mapcheck('i', '') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('i', 't') | catch | echo v:exception | endtry
try | echo mapcheck('i', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('x', '') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '!') | catch | echo v:exception | endtry
try | echo mapcheck('', '') | catch | echo v:exception | endtry
try | echo mapcheck('', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('', 't') | catch | echo v:exception | endtry
try | echo mapcheck('', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '!') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | map! <C-b> <Left>| catch | echo v:exception | endtry
try | echo hasmapto('', '') | catch | echo v:exception | endtry
try | echo hasmapto('', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('', 's') | catch | echo v:exception | endtry
try | echo hasmapto('', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('', 't') | catch | echo v:exception | endtry
try | echo hasmapto('', '!') | catch | echo v:exception | endtry
try | echo hasmapto('', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('x', '') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('x', 's') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('x', 't') | catch | echo v:exception | endtry
try | echo hasmapto('x', '!') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('y', '') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('y', 's') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('y', 't') | catch | echo v:exception | endtry
try | echo hasmapto('y', '!') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('f', '') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('f', 's') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('f', 't') | catch | echo v:exception | endtry
try | echo hasmapto('f', '!') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 's') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 't') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '!') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('=', '') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('=', 's') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('=', 't') | catch | echo v:exception | endtry
try | echo hasmapto('=', '!') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('b', '') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('b', 's') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('b', 't') | catch | echo v:exception | endtry
try | echo hasmapto('b', '!') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('w', '') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('w', 's') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('w', 't') | catch | echo v:exception | endtry
try | echo hasmapto('w', '!') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'ic') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | map! <C-b> <Left>| catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs . v:val.mode . v:val.buffer') | catch | echo v:exception | endtry
try | echo maplist(1) | catch | echo v:exception | endtry
try | echo len(maplist()) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | tnoremap <Esc> <C-\><C-N>| catch | echo v:exception | endtry
try | echo maparg('ab', '') | catch | echo v:exception | endtry
try | echo maparg('ab', 'n') | catch | echo v:exception | endtry
try | echo maparg('ab', 'i') | catch | echo v:exception | endtry
try | echo maparg('ab', 'c') | catch | echo v:exception | endtry
try | echo maparg('ab', 'v') | catch | echo v:exception | endtry
try | echo maparg('ab', 'x') | catch | echo v:exception | endtry
try | echo maparg('ab', 's') | catch | echo v:exception | endtry
try | echo maparg('ab', 'o') | catch | echo v:exception | endtry
try | echo maparg('ab', 'l') | catch | echo v:exception | endtry
try | echo maparg('ab', 't') | catch | echo v:exception | endtry
try | echo maparg('ab', '!') | catch | echo v:exception | endtry
try | echo maparg('ab', 'z') | catch | echo v:exception | endtry
try | echo maparg('ab', 'nv') | catch | echo v:exception | endtry
try | echo maparg('ab', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('\x', '') | catch | echo v:exception | endtry
try | echo maparg('\x', 'n') | catch | echo v:exception | endtry
try | echo maparg('\x', 'i') | catch | echo v:exception | endtry
try | echo maparg('\x', 'c') | catch | echo v:exception | endtry
try | echo maparg('\x', 'v') | catch | echo v:exception | endtry
try | echo maparg('\x', 'x') | catch | echo v:exception | endtry
try | echo maparg('\x', 's') | catch | echo v:exception | endtry
try | echo maparg('\x', 'o') | catch | echo v:exception | endtry
try | echo maparg('\x', 'l') | catch | echo v:exception | endtry
try | echo maparg('\x', 't') | catch | echo v:exception | endtry
try | echo maparg('\x', '!') | catch | echo v:exception | endtry
try | echo maparg('\x', 'z') | catch | echo v:exception | endtry
try | echo maparg('\x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('\x', 'no') | catch | echo v:exception | endtry
try | echo maparg('q', '') | catch | echo v:exception | endtry
try | echo maparg('q', 'n') | catch | echo v:exception | endtry
try | echo maparg('q', 'i') | catch | echo v:exception | endtry
try | echo maparg('q', 'c') | catch | echo v:exception | endtry
try | echo maparg('q', 'v') | catch | echo v:exception | endtry
try | echo maparg('q', 'x') | catch | echo v:exception | endtry
try | echo maparg('q', 's') | catch | echo v:exception | endtry
try | echo maparg('q', 'o') | catch | echo v:exception | endtry
try | echo maparg('q', 'l') | catch | echo v:exception | endtry
try | echo maparg('q', 't') | catch | echo v:exception | endtry
try | echo maparg('q', '!') | catch | echo v:exception | endtry
try | echo maparg('q', 'z') | catch | echo v:exception | endtry
try | echo maparg('q', 'nv') | catch | echo v:exception | endtry
try | echo maparg('q', 'no') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 's') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 't') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '!') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 's') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'no') | catch | echo v:exception | endtry
try | echo maparg('w', '') | catch | echo v:exception | endtry
try | echo maparg('w', 'n') | catch | echo v:exception | endtry
try | echo maparg('w', 'i') | catch | echo v:exception | endtry
try | echo maparg('w', 'c') | catch | echo v:exception | endtry
try | echo maparg('w', 'v') | catch | echo v:exception | endtry
try | echo maparg('w', 'x') | catch | echo v:exception | endtry
try | echo maparg('w', 's') | catch | echo v:exception | endtry
try | echo maparg('w', 'o') | catch | echo v:exception | endtry
try | echo maparg('w', 'l') | catch | echo v:exception | endtry
try | echo maparg('w', 't') | catch | echo v:exception | endtry
try | echo maparg('w', '!') | catch | echo v:exception | endtry
try | echo maparg('w', 'z') | catch | echo v:exception | endtry
try | echo maparg('w', 'nv') | catch | echo v:exception | endtry
try | echo maparg('w', 'no') | catch | echo v:exception | endtry
try | echo maparg('i', '') | catch | echo v:exception | endtry
try | echo maparg('i', 'n') | catch | echo v:exception | endtry
try | echo maparg('i', 'i') | catch | echo v:exception | endtry
try | echo maparg('i', 'c') | catch | echo v:exception | endtry
try | echo maparg('i', 'v') | catch | echo v:exception | endtry
try | echo maparg('i', 'x') | catch | echo v:exception | endtry
try | echo maparg('i', 's') | catch | echo v:exception | endtry
try | echo maparg('i', 'o') | catch | echo v:exception | endtry
try | echo maparg('i', 'l') | catch | echo v:exception | endtry
try | echo maparg('i', 't') | catch | echo v:exception | endtry
try | echo maparg('i', '!') | catch | echo v:exception | endtry
try | echo maparg('i', 'z') | catch | echo v:exception | endtry
try | echo maparg('i', 'nv') | catch | echo v:exception | endtry
try | echo maparg('i', 'no') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('a', '') | catch | echo v:exception | endtry
try | echo maparg('a', 'n') | catch | echo v:exception | endtry
try | echo maparg('a', 'i') | catch | echo v:exception | endtry
try | echo maparg('a', 'c') | catch | echo v:exception | endtry
try | echo maparg('a', 'v') | catch | echo v:exception | endtry
try | echo maparg('a', 'x') | catch | echo v:exception | endtry
try | echo maparg('a', 's') | catch | echo v:exception | endtry
try | echo maparg('a', 'o') | catch | echo v:exception | endtry
try | echo maparg('a', 'l') | catch | echo v:exception | endtry
try | echo maparg('a', 't') | catch | echo v:exception | endtry
try | echo maparg('a', '!') | catch | echo v:exception | endtry
try | echo maparg('a', 'z') | catch | echo v:exception | endtry
try | echo maparg('a', 'nv') | catch | echo v:exception | endtry
try | echo maparg('a', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'no') | catch | echo v:exception | endtry
try | echo maparg('x', '') | catch | echo v:exception | endtry
try | echo maparg('x', 'n') | catch | echo v:exception | endtry
try | echo maparg('x', 'i') | catch | echo v:exception | endtry
try | echo maparg('x', 'c') | catch | echo v:exception | endtry
try | echo maparg('x', 'v') | catch | echo v:exception | endtry
try | echo maparg('x', 'x') | catch | echo v:exception | endtry
try | echo maparg('x', 's') | catch | echo v:exception | endtry
try | echo maparg('x', 'o') | catch | echo v:exception | endtry
try | echo maparg('x', 'l') | catch | echo v:exception | endtry
try | echo maparg('x', 't') | catch | echo v:exception | endtry
try | echo maparg('x', '!') | catch | echo v:exception | endtry
try | echo maparg('x', 'z') | catch | echo v:exception | endtry
try | echo maparg('x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('x', 'no') | catch | echo v:exception | endtry
try | echo maparg('', '') | catch | echo v:exception | endtry
try | echo maparg('', 'n') | catch | echo v:exception | endtry
try | echo maparg('', 'i') | catch | echo v:exception | endtry
try | echo maparg('', 'c') | catch | echo v:exception | endtry
try | echo maparg('', 'v') | catch | echo v:exception | endtry
try | echo maparg('', 'x') | catch | echo v:exception | endtry
try | echo maparg('', 's') | catch | echo v:exception | endtry
try | echo maparg('', 'o') | catch | echo v:exception | endtry
try | echo maparg('', 'l') | catch | echo v:exception | endtry
try | echo maparg('', 't') | catch | echo v:exception | endtry
try | echo maparg('', '!') | catch | echo v:exception | endtry
try | echo maparg('', 'z') | catch | echo v:exception | endtry
try | echo maparg('', 'nv') | catch | echo v:exception | endtry
try | echo maparg('', 'no') | catch | echo v:exception | endtry
try | echo maparg('^A', '') | catch | echo v:exception | endtry
try | echo maparg('^A', 'n') | catch | echo v:exception | endtry
try | echo maparg('^A', 'i') | catch | echo v:exception | endtry
try | echo maparg('^A', 'c') | catch | echo v:exception | endtry
try | echo maparg('^A', 'v') | catch | echo v:exception | endtry
try | echo maparg('^A', 'x') | catch | echo v:exception | endtry
try | echo maparg('^A', 's') | catch | echo v:exception | endtry
try | echo maparg('^A', 'o') | catch | echo v:exception | endtry
try | echo maparg('^A', 'l') | catch | echo v:exception | endtry
try | echo maparg('^A', 't') | catch | echo v:exception | endtry
try | echo maparg('^A', '!') | catch | echo v:exception | endtry
try | echo maparg('^A', 'z') | catch | echo v:exception | endtry
try | echo maparg('^A', 'nv') | catch | echo v:exception | endtry
try | echo maparg('^A', 'no') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 's') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 't') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '!') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'no') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | tnoremap <Esc> <C-\><C-N>| catch | echo v:exception | endtry
try | echo F(maparg('ab', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '!', 0, 1)) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | tnoremap <Esc> <C-\><C-N>| catch | echo v:exception | endtry
try | echo mapcheck('a', '') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('a', 't') | catch | echo v:exception | endtry
try | echo mapcheck('a', '!') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 't') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '!') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 't') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('q', '') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('q', 't') | catch | echo v:exception | endtry
try | echo mapcheck('q', '!') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 't') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('w', '') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('w', 't') | catch | echo v:exception | endtry
try | echo mapcheck('w', '!') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 't') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '!') | catch | echo v:exception | endtry
try | echo mapcheck('i', '') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('i', 't') | catch | echo v:exception | endtry
try | echo mapcheck('i', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('x', '') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '!') | catch | echo v:exception | endtry
try | echo mapcheck('', '') | catch | echo v:exception | endtry
try | echo mapcheck('', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('', 't') | catch | echo v:exception | endtry
try | echo mapcheck('', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '!') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | tnoremap <Esc> <C-\><C-N>| catch | echo v:exception | endtry
try | echo hasmapto('', '') | catch | echo v:exception | endtry
try | echo hasmapto('', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('', 's') | catch | echo v:exception | endtry
try | echo hasmapto('', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('', 't') | catch | echo v:exception | endtry
try | echo hasmapto('', '!') | catch | echo v:exception | endtry
try | echo hasmapto('', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('x', '') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('x', 's') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('x', 't') | catch | echo v:exception | endtry
try | echo hasmapto('x', '!') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('y', '') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('y', 's') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('y', 't') | catch | echo v:exception | endtry
try | echo hasmapto('y', '!') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('f', '') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('f', 's') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('f', 't') | catch | echo v:exception | endtry
try | echo hasmapto('f', '!') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 's') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 't') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '!') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('=', '') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('=', 's') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('=', 't') | catch | echo v:exception | endtry
try | echo hasmapto('=', '!') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('b', '') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('b', 's') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('b', 't') | catch | echo v:exception | endtry
try | echo hasmapto('b', '!') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('w', '') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('w', 's') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('w', 't') | catch | echo v:exception | endtry
try | echo hasmapto('w', '!') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'ic') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | tnoremap <Esc> <C-\><C-N>| catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs . v:val.mode . v:val.buffer') | catch | echo v:exception | endtry
try | echo maplist(1) | catch | echo v:exception | endtry
try | echo len(maplist()) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap <Space> x| catch | echo v:exception | endtry
try | echo maparg('ab', '') | catch | echo v:exception | endtry
try | echo maparg('ab', 'n') | catch | echo v:exception | endtry
try | echo maparg('ab', 'i') | catch | echo v:exception | endtry
try | echo maparg('ab', 'c') | catch | echo v:exception | endtry
try | echo maparg('ab', 'v') | catch | echo v:exception | endtry
try | echo maparg('ab', 'x') | catch | echo v:exception | endtry
try | echo maparg('ab', 's') | catch | echo v:exception | endtry
try | echo maparg('ab', 'o') | catch | echo v:exception | endtry
try | echo maparg('ab', 'l') | catch | echo v:exception | endtry
try | echo maparg('ab', 't') | catch | echo v:exception | endtry
try | echo maparg('ab', '!') | catch | echo v:exception | endtry
try | echo maparg('ab', 'z') | catch | echo v:exception | endtry
try | echo maparg('ab', 'nv') | catch | echo v:exception | endtry
try | echo maparg('ab', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('\x', '') | catch | echo v:exception | endtry
try | echo maparg('\x', 'n') | catch | echo v:exception | endtry
try | echo maparg('\x', 'i') | catch | echo v:exception | endtry
try | echo maparg('\x', 'c') | catch | echo v:exception | endtry
try | echo maparg('\x', 'v') | catch | echo v:exception | endtry
try | echo maparg('\x', 'x') | catch | echo v:exception | endtry
try | echo maparg('\x', 's') | catch | echo v:exception | endtry
try | echo maparg('\x', 'o') | catch | echo v:exception | endtry
try | echo maparg('\x', 'l') | catch | echo v:exception | endtry
try | echo maparg('\x', 't') | catch | echo v:exception | endtry
try | echo maparg('\x', '!') | catch | echo v:exception | endtry
try | echo maparg('\x', 'z') | catch | echo v:exception | endtry
try | echo maparg('\x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('\x', 'no') | catch | echo v:exception | endtry
try | echo maparg('q', '') | catch | echo v:exception | endtry
try | echo maparg('q', 'n') | catch | echo v:exception | endtry
try | echo maparg('q', 'i') | catch | echo v:exception | endtry
try | echo maparg('q', 'c') | catch | echo v:exception | endtry
try | echo maparg('q', 'v') | catch | echo v:exception | endtry
try | echo maparg('q', 'x') | catch | echo v:exception | endtry
try | echo maparg('q', 's') | catch | echo v:exception | endtry
try | echo maparg('q', 'o') | catch | echo v:exception | endtry
try | echo maparg('q', 'l') | catch | echo v:exception | endtry
try | echo maparg('q', 't') | catch | echo v:exception | endtry
try | echo maparg('q', '!') | catch | echo v:exception | endtry
try | echo maparg('q', 'z') | catch | echo v:exception | endtry
try | echo maparg('q', 'nv') | catch | echo v:exception | endtry
try | echo maparg('q', 'no') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 's') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 't') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '!') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 's') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'no') | catch | echo v:exception | endtry
try | echo maparg('w', '') | catch | echo v:exception | endtry
try | echo maparg('w', 'n') | catch | echo v:exception | endtry
try | echo maparg('w', 'i') | catch | echo v:exception | endtry
try | echo maparg('w', 'c') | catch | echo v:exception | endtry
try | echo maparg('w', 'v') | catch | echo v:exception | endtry
try | echo maparg('w', 'x') | catch | echo v:exception | endtry
try | echo maparg('w', 's') | catch | echo v:exception | endtry
try | echo maparg('w', 'o') | catch | echo v:exception | endtry
try | echo maparg('w', 'l') | catch | echo v:exception | endtry
try | echo maparg('w', 't') | catch | echo v:exception | endtry
try | echo maparg('w', '!') | catch | echo v:exception | endtry
try | echo maparg('w', 'z') | catch | echo v:exception | endtry
try | echo maparg('w', 'nv') | catch | echo v:exception | endtry
try | echo maparg('w', 'no') | catch | echo v:exception | endtry
try | echo maparg('i', '') | catch | echo v:exception | endtry
try | echo maparg('i', 'n') | catch | echo v:exception | endtry
try | echo maparg('i', 'i') | catch | echo v:exception | endtry
try | echo maparg('i', 'c') | catch | echo v:exception | endtry
try | echo maparg('i', 'v') | catch | echo v:exception | endtry
try | echo maparg('i', 'x') | catch | echo v:exception | endtry
try | echo maparg('i', 's') | catch | echo v:exception | endtry
try | echo maparg('i', 'o') | catch | echo v:exception | endtry
try | echo maparg('i', 'l') | catch | echo v:exception | endtry
try | echo maparg('i', 't') | catch | echo v:exception | endtry
try | echo maparg('i', '!') | catch | echo v:exception | endtry
try | echo maparg('i', 'z') | catch | echo v:exception | endtry
try | echo maparg('i', 'nv') | catch | echo v:exception | endtry
try | echo maparg('i', 'no') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('a', '') | catch | echo v:exception | endtry
try | echo maparg('a', 'n') | catch | echo v:exception | endtry
try | echo maparg('a', 'i') | catch | echo v:exception | endtry
try | echo maparg('a', 'c') | catch | echo v:exception | endtry
try | echo maparg('a', 'v') | catch | echo v:exception | endtry
try | echo maparg('a', 'x') | catch | echo v:exception | endtry
try | echo maparg('a', 's') | catch | echo v:exception | endtry
try | echo maparg('a', 'o') | catch | echo v:exception | endtry
try | echo maparg('a', 'l') | catch | echo v:exception | endtry
try | echo maparg('a', 't') | catch | echo v:exception | endtry
try | echo maparg('a', '!') | catch | echo v:exception | endtry
try | echo maparg('a', 'z') | catch | echo v:exception | endtry
try | echo maparg('a', 'nv') | catch | echo v:exception | endtry
try | echo maparg('a', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'no') | catch | echo v:exception | endtry
try | echo maparg('x', '') | catch | echo v:exception | endtry
try | echo maparg('x', 'n') | catch | echo v:exception | endtry
try | echo maparg('x', 'i') | catch | echo v:exception | endtry
try | echo maparg('x', 'c') | catch | echo v:exception | endtry
try | echo maparg('x', 'v') | catch | echo v:exception | endtry
try | echo maparg('x', 'x') | catch | echo v:exception | endtry
try | echo maparg('x', 's') | catch | echo v:exception | endtry
try | echo maparg('x', 'o') | catch | echo v:exception | endtry
try | echo maparg('x', 'l') | catch | echo v:exception | endtry
try | echo maparg('x', 't') | catch | echo v:exception | endtry
try | echo maparg('x', '!') | catch | echo v:exception | endtry
try | echo maparg('x', 'z') | catch | echo v:exception | endtry
try | echo maparg('x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('x', 'no') | catch | echo v:exception | endtry
try | echo maparg('', '') | catch | echo v:exception | endtry
try | echo maparg('', 'n') | catch | echo v:exception | endtry
try | echo maparg('', 'i') | catch | echo v:exception | endtry
try | echo maparg('', 'c') | catch | echo v:exception | endtry
try | echo maparg('', 'v') | catch | echo v:exception | endtry
try | echo maparg('', 'x') | catch | echo v:exception | endtry
try | echo maparg('', 's') | catch | echo v:exception | endtry
try | echo maparg('', 'o') | catch | echo v:exception | endtry
try | echo maparg('', 'l') | catch | echo v:exception | endtry
try | echo maparg('', 't') | catch | echo v:exception | endtry
try | echo maparg('', '!') | catch | echo v:exception | endtry
try | echo maparg('', 'z') | catch | echo v:exception | endtry
try | echo maparg('', 'nv') | catch | echo v:exception | endtry
try | echo maparg('', 'no') | catch | echo v:exception | endtry
try | echo maparg('^A', '') | catch | echo v:exception | endtry
try | echo maparg('^A', 'n') | catch | echo v:exception | endtry
try | echo maparg('^A', 'i') | catch | echo v:exception | endtry
try | echo maparg('^A', 'c') | catch | echo v:exception | endtry
try | echo maparg('^A', 'v') | catch | echo v:exception | endtry
try | echo maparg('^A', 'x') | catch | echo v:exception | endtry
try | echo maparg('^A', 's') | catch | echo v:exception | endtry
try | echo maparg('^A', 'o') | catch | echo v:exception | endtry
try | echo maparg('^A', 'l') | catch | echo v:exception | endtry
try | echo maparg('^A', 't') | catch | echo v:exception | endtry
try | echo maparg('^A', '!') | catch | echo v:exception | endtry
try | echo maparg('^A', 'z') | catch | echo v:exception | endtry
try | echo maparg('^A', 'nv') | catch | echo v:exception | endtry
try | echo maparg('^A', 'no') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 's') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 't') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '!') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'no') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap <Space> x| catch | echo v:exception | endtry
try | echo F(maparg('ab', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '!', 0, 1)) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap <Space> x| catch | echo v:exception | endtry
try | echo mapcheck('a', '') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('a', 't') | catch | echo v:exception | endtry
try | echo mapcheck('a', '!') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 't') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '!') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 't') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('q', '') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('q', 't') | catch | echo v:exception | endtry
try | echo mapcheck('q', '!') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 't') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('w', '') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('w', 't') | catch | echo v:exception | endtry
try | echo mapcheck('w', '!') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 't') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '!') | catch | echo v:exception | endtry
try | echo mapcheck('i', '') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('i', 't') | catch | echo v:exception | endtry
try | echo mapcheck('i', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('x', '') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '!') | catch | echo v:exception | endtry
try | echo mapcheck('', '') | catch | echo v:exception | endtry
try | echo mapcheck('', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('', 't') | catch | echo v:exception | endtry
try | echo mapcheck('', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '!') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap <Space> x| catch | echo v:exception | endtry
try | echo hasmapto('', '') | catch | echo v:exception | endtry
try | echo hasmapto('', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('', 's') | catch | echo v:exception | endtry
try | echo hasmapto('', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('', 't') | catch | echo v:exception | endtry
try | echo hasmapto('', '!') | catch | echo v:exception | endtry
try | echo hasmapto('', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('x', '') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('x', 's') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('x', 't') | catch | echo v:exception | endtry
try | echo hasmapto('x', '!') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('y', '') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('y', 's') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('y', 't') | catch | echo v:exception | endtry
try | echo hasmapto('y', '!') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('f', '') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('f', 's') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('f', 't') | catch | echo v:exception | endtry
try | echo hasmapto('f', '!') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 's') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 't') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '!') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('=', '') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('=', 's') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('=', 't') | catch | echo v:exception | endtry
try | echo hasmapto('=', '!') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('b', '') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('b', 's') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('b', 't') | catch | echo v:exception | endtry
try | echo hasmapto('b', '!') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('w', '') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('w', 's') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('w', 't') | catch | echo v:exception | endtry
try | echo hasmapto('w', '!') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'ic') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap <Space> x| catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs . v:val.mode . v:val.buffer') | catch | echo v:exception | endtry
try | echo maplist(1) | catch | echo v:exception | endtry
try | echo len(maplist()) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap <buffer> <Space>y x y| catch | echo v:exception | endtry
try | echo maparg('ab', '') | catch | echo v:exception | endtry
try | echo maparg('ab', 'n') | catch | echo v:exception | endtry
try | echo maparg('ab', 'i') | catch | echo v:exception | endtry
try | echo maparg('ab', 'c') | catch | echo v:exception | endtry
try | echo maparg('ab', 'v') | catch | echo v:exception | endtry
try | echo maparg('ab', 'x') | catch | echo v:exception | endtry
try | echo maparg('ab', 's') | catch | echo v:exception | endtry
try | echo maparg('ab', 'o') | catch | echo v:exception | endtry
try | echo maparg('ab', 'l') | catch | echo v:exception | endtry
try | echo maparg('ab', 't') | catch | echo v:exception | endtry
try | echo maparg('ab', '!') | catch | echo v:exception | endtry
try | echo maparg('ab', 'z') | catch | echo v:exception | endtry
try | echo maparg('ab', 'nv') | catch | echo v:exception | endtry
try | echo maparg('ab', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-A>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<c-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('\x', '') | catch | echo v:exception | endtry
try | echo maparg('\x', 'n') | catch | echo v:exception | endtry
try | echo maparg('\x', 'i') | catch | echo v:exception | endtry
try | echo maparg('\x', 'c') | catch | echo v:exception | endtry
try | echo maparg('\x', 'v') | catch | echo v:exception | endtry
try | echo maparg('\x', 'x') | catch | echo v:exception | endtry
try | echo maparg('\x', 's') | catch | echo v:exception | endtry
try | echo maparg('\x', 'o') | catch | echo v:exception | endtry
try | echo maparg('\x', 'l') | catch | echo v:exception | endtry
try | echo maparg('\x', 't') | catch | echo v:exception | endtry
try | echo maparg('\x', '!') | catch | echo v:exception | endtry
try | echo maparg('\x', 'z') | catch | echo v:exception | endtry
try | echo maparg('\x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('\x', 'no') | catch | echo v:exception | endtry
try | echo maparg('q', '') | catch | echo v:exception | endtry
try | echo maparg('q', 'n') | catch | echo v:exception | endtry
try | echo maparg('q', 'i') | catch | echo v:exception | endtry
try | echo maparg('q', 'c') | catch | echo v:exception | endtry
try | echo maparg('q', 'v') | catch | echo v:exception | endtry
try | echo maparg('q', 'x') | catch | echo v:exception | endtry
try | echo maparg('q', 's') | catch | echo v:exception | endtry
try | echo maparg('q', 'o') | catch | echo v:exception | endtry
try | echo maparg('q', 'l') | catch | echo v:exception | endtry
try | echo maparg('q', 't') | catch | echo v:exception | endtry
try | echo maparg('q', '!') | catch | echo v:exception | endtry
try | echo maparg('q', 'z') | catch | echo v:exception | endtry
try | echo maparg('q', 'nv') | catch | echo v:exception | endtry
try | echo maparg('q', 'no') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 's') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 't') | catch | echo v:exception | endtry
try | echo maparg('<F5>', '!') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<F5>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 's') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<S-Tab>', 'no') | catch | echo v:exception | endtry
try | echo maparg('w', '') | catch | echo v:exception | endtry
try | echo maparg('w', 'n') | catch | echo v:exception | endtry
try | echo maparg('w', 'i') | catch | echo v:exception | endtry
try | echo maparg('w', 'c') | catch | echo v:exception | endtry
try | echo maparg('w', 'v') | catch | echo v:exception | endtry
try | echo maparg('w', 'x') | catch | echo v:exception | endtry
try | echo maparg('w', 's') | catch | echo v:exception | endtry
try | echo maparg('w', 'o') | catch | echo v:exception | endtry
try | echo maparg('w', 'l') | catch | echo v:exception | endtry
try | echo maparg('w', 't') | catch | echo v:exception | endtry
try | echo maparg('w', '!') | catch | echo v:exception | endtry
try | echo maparg('w', 'z') | catch | echo v:exception | endtry
try | echo maparg('w', 'nv') | catch | echo v:exception | endtry
try | echo maparg('w', 'no') | catch | echo v:exception | endtry
try | echo maparg('i', '') | catch | echo v:exception | endtry
try | echo maparg('i', 'n') | catch | echo v:exception | endtry
try | echo maparg('i', 'i') | catch | echo v:exception | endtry
try | echo maparg('i', 'c') | catch | echo v:exception | endtry
try | echo maparg('i', 'v') | catch | echo v:exception | endtry
try | echo maparg('i', 'x') | catch | echo v:exception | endtry
try | echo maparg('i', 's') | catch | echo v:exception | endtry
try | echo maparg('i', 'o') | catch | echo v:exception | endtry
try | echo maparg('i', 'l') | catch | echo v:exception | endtry
try | echo maparg('i', 't') | catch | echo v:exception | endtry
try | echo maparg('i', '!') | catch | echo v:exception | endtry
try | echo maparg('i', 'z') | catch | echo v:exception | endtry
try | echo maparg('i', 'nv') | catch | echo v:exception | endtry
try | echo maparg('i', 'no') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 's') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 't') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', '!') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<M-a>', 'no') | catch | echo v:exception | endtry
try | echo maparg('a', '') | catch | echo v:exception | endtry
try | echo maparg('a', 'n') | catch | echo v:exception | endtry
try | echo maparg('a', 'i') | catch | echo v:exception | endtry
try | echo maparg('a', 'c') | catch | echo v:exception | endtry
try | echo maparg('a', 'v') | catch | echo v:exception | endtry
try | echo maparg('a', 'x') | catch | echo v:exception | endtry
try | echo maparg('a', 's') | catch | echo v:exception | endtry
try | echo maparg('a', 'o') | catch | echo v:exception | endtry
try | echo maparg('a', 'l') | catch | echo v:exception | endtry
try | echo maparg('a', 't') | catch | echo v:exception | endtry
try | echo maparg('a', '!') | catch | echo v:exception | endtry
try | echo maparg('a', 'z') | catch | echo v:exception | endtry
try | echo maparg('a', 'nv') | catch | echo v:exception | endtry
try | echo maparg('a', 'no') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 's') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 't') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', '!') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<C-B>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Esc>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>', 'no') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'x') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 's') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'o') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 't') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', '!') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'z') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<Space>y', 'no') | catch | echo v:exception | endtry
try | echo maparg('x', '') | catch | echo v:exception | endtry
try | echo maparg('x', 'n') | catch | echo v:exception | endtry
try | echo maparg('x', 'i') | catch | echo v:exception | endtry
try | echo maparg('x', 'c') | catch | echo v:exception | endtry
try | echo maparg('x', 'v') | catch | echo v:exception | endtry
try | echo maparg('x', 'x') | catch | echo v:exception | endtry
try | echo maparg('x', 's') | catch | echo v:exception | endtry
try | echo maparg('x', 'o') | catch | echo v:exception | endtry
try | echo maparg('x', 'l') | catch | echo v:exception | endtry
try | echo maparg('x', 't') | catch | echo v:exception | endtry
try | echo maparg('x', '!') | catch | echo v:exception | endtry
try | echo maparg('x', 'z') | catch | echo v:exception | endtry
try | echo maparg('x', 'nv') | catch | echo v:exception | endtry
try | echo maparg('x', 'no') | catch | echo v:exception | endtry
try | echo maparg('', '') | catch | echo v:exception | endtry
try | echo maparg('', 'n') | catch | echo v:exception | endtry
try | echo maparg('', 'i') | catch | echo v:exception | endtry
try | echo maparg('', 'c') | catch | echo v:exception | endtry
try | echo maparg('', 'v') | catch | echo v:exception | endtry
try | echo maparg('', 'x') | catch | echo v:exception | endtry
try | echo maparg('', 's') | catch | echo v:exception | endtry
try | echo maparg('', 'o') | catch | echo v:exception | endtry
try | echo maparg('', 'l') | catch | echo v:exception | endtry
try | echo maparg('', 't') | catch | echo v:exception | endtry
try | echo maparg('', '!') | catch | echo v:exception | endtry
try | echo maparg('', 'z') | catch | echo v:exception | endtry
try | echo maparg('', 'nv') | catch | echo v:exception | endtry
try | echo maparg('', 'no') | catch | echo v:exception | endtry
try | echo maparg('^A', '') | catch | echo v:exception | endtry
try | echo maparg('^A', 'n') | catch | echo v:exception | endtry
try | echo maparg('^A', 'i') | catch | echo v:exception | endtry
try | echo maparg('^A', 'c') | catch | echo v:exception | endtry
try | echo maparg('^A', 'v') | catch | echo v:exception | endtry
try | echo maparg('^A', 'x') | catch | echo v:exception | endtry
try | echo maparg('^A', 's') | catch | echo v:exception | endtry
try | echo maparg('^A', 'o') | catch | echo v:exception | endtry
try | echo maparg('^A', 'l') | catch | echo v:exception | endtry
try | echo maparg('^A', 't') | catch | echo v:exception | endtry
try | echo maparg('^A', '!') | catch | echo v:exception | endtry
try | echo maparg('^A', 'z') | catch | echo v:exception | endtry
try | echo maparg('^A', 'nv') | catch | echo v:exception | endtry
try | echo maparg('^A', 'no') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'n') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'i') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'c') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'v') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'x') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 's') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'o') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'l') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 't') | catch | echo v:exception | endtry
try | echo maparg('<lt>', '!') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'z') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'nv') | catch | echo v:exception | endtry
try | echo maparg('<lt>', 'no') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap <buffer> <Space>y x y| catch | echo v:exception | endtry
try | echo F(maparg('ab', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('ab', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<c-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('\x', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('q', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('w', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('i', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('a', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<C-B>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y', '!', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'n', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'i', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'c', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'v', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'x', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 's', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'o', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 'l', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', 't', 0, 1)) | catch | echo v:exception | endtry
try | echo F(maparg('x', '!', 0, 1)) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap <buffer> <Space>y x y| catch | echo v:exception | endtry
try | echo mapcheck('a', '') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('a', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('a', 't') | catch | echo v:exception | endtry
try | echo mapcheck('a', '!') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('ab', 't') | catch | echo v:exception | endtry
try | echo mapcheck('ab', '!') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('abc', 't') | catch | echo v:exception | endtry
try | echo mapcheck('abc', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('q', '') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('q', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('q', 't') | catch | echo v:exception | endtry
try | echo mapcheck('q', '!') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('qq', 't') | catch | echo v:exception | endtry
try | echo mapcheck('qq', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<S-Tab>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('w', '') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('w', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('w', 't') | catch | echo v:exception | endtry
try | echo mapcheck('w', '!') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('wx', 't') | catch | echo v:exception | endtry
try | echo mapcheck('wx', '!') | catch | echo v:exception | endtry
try | echo mapcheck('i', '') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('i', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('i', 't') | catch | echo v:exception | endtry
try | echo mapcheck('i', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<M-a>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('x', '') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('x', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('x', 't') | catch | echo v:exception | endtry
try | echo mapcheck('x', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>yz', '!') | catch | echo v:exception | endtry
try | echo mapcheck('', '') | catch | echo v:exception | endtry
try | echo mapcheck('', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('', 't') | catch | echo v:exception | endtry
try | echo mapcheck('', '!') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', 't') | catch | echo v:exception | endtry
try | echo mapcheck('<Esc>', '!') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap <buffer> <Space>y x y| catch | echo v:exception | endtry
try | echo hasmapto('', '') | catch | echo v:exception | endtry
try | echo hasmapto('', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('', 's') | catch | echo v:exception | endtry
try | echo hasmapto('', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('', 't') | catch | echo v:exception | endtry
try | echo hasmapto('', '!') | catch | echo v:exception | endtry
try | echo hasmapto('', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline(1)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 's') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 't') | catch | echo v:exception | endtry
try | echo hasmapto('getline', '!') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('getline', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('x', '') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('x', 's') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('x', 't') | catch | echo v:exception | endtry
try | echo hasmapto('x', '!') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('x', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('y', '') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('y', 's') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('y', 't') | catch | echo v:exception | endtry
try | echo hasmapto('y', '!') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('y', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Esc>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<lt>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('f', '') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('f', 's') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('f', 't') | catch | echo v:exception | endtry
try | echo hasmapto('f', '!') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('f', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 's') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 't') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', '!') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('SNR', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Nop>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-R>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('=', '') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('=', 's') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('=', 't') | catch | echo v:exception | endtry
try | echo hasmapto('=', '!') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('=', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Left>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<Plug>(x)', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 's') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 't') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', '!') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('<C-V>', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('b', '') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('b', 's') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('b', 't') | catch | echo v:exception | endtry
try | echo hasmapto('b', '!') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('b', 'ic') | catch | echo v:exception | endtry
try | echo hasmapto('w', '') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'n') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'v') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'x') | catch | echo v:exception | endtry
try | echo hasmapto('w', 's') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'o') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'i') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'c') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'l') | catch | echo v:exception | endtry
try | echo hasmapto('w', 't') | catch | echo v:exception | endtry
try | echo hasmapto('w', '!') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'nvo') | catch | echo v:exception | endtry
try | echo hasmapto('w', 'ic') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap <buffer> <Space>y x y| catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs . v:val.mode . v:val.buffer') | catch | echo v:exception | endtry
try | echo maplist(1) | catch | echo v:exception | endtry
try | echo len(maplist()) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nnoremap <silent> <buffer> <nowait> <expr> ab getline(1)| catch | echo v:exception | endtry
try | inoremap <C-a> <Esc>x<lt>y<Space>| catch | echo v:exception | endtry
try | map <Leader>x <SID>f| catch | echo v:exception | endtry
try | nmap q <Nop>| catch | echo v:exception | endtry
try | cnoremap <F5> <C-R>=1<CR>| catch | echo v:exception | endtry
try | vnoremap <S-Tab> <C-V><Esc>| catch | echo v:exception | endtry
try | xnoremap <script> w b| catch | echo v:exception | endtry
try | onoremap i <Plug>(x)| catch | echo v:exception | endtry
try | snoremap <M-a> <Esc>| catch | echo v:exception | endtry
try | lnoremap a b| catch | echo v:exception | endtry
try | map! <C-b> <Left>| catch | echo v:exception | endtry
try | tnoremap <Esc> <C-\><C-N>| catch | echo v:exception | endtry
try | nmap <Space> x| catch | echo v:exception | endtry
try | nmap <buffer> <Space>y x y| catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs . v:val.mode . v:val.buffer') | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nnoremap <silent> <buffer> <nowait> <expr> ab getline(1)| catch | echo v:exception | endtry
try | inoremap <C-a> <Esc>x<lt>y<Space>| catch | echo v:exception | endtry
try | map <Leader>x <SID>f| catch | echo v:exception | endtry
try | nmap q <Nop>| catch | echo v:exception | endtry
try | cnoremap <F5> <C-R>=1<CR>| catch | echo v:exception | endtry
try | vnoremap <S-Tab> <C-V><Esc>| catch | echo v:exception | endtry
try | xnoremap <script> w b| catch | echo v:exception | endtry
try | onoremap i <Plug>(x)| catch | echo v:exception | endtry
try | snoremap <M-a> <Esc>| catch | echo v:exception | endtry
try | lnoremap a b| catch | echo v:exception | endtry
try | map! <C-b> <Left>| catch | echo v:exception | endtry
try | tnoremap <Esc> <C-\><C-N>| catch | echo v:exception | endtry
try | nmap <Space> x| catch | echo v:exception | endtry
try | nmap <buffer> <Space>y x y| catch | echo v:exception | endtry
try | echo mapcheck('a') | catch | echo v:exception | endtry
try | echo mapcheck('ab') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>') | catch | echo v:exception | endtry
try | echo mapcheck('<Space>y') | catch | echo v:exception | endtry
try | echo mapcheck('q') | catch | echo v:exception | endtry
try | echo mapcheck('w') | catch | echo v:exception | endtry
try | echo mapcheck('i') | catch | echo v:exception | endtry
try | echo mapcheck('x') | catch | echo v:exception | endtry
try | echo mapcheck('<F5>') | catch | echo v:exception | endtry
try | echo mapcheck('<C-B>') | catch | echo v:exception | endtry
try | echo maparg('a') | catch | echo v:exception | endtry
try | echo maparg('ab') | catch | echo v:exception | endtry
try | echo maparg('<C-A>') | catch | echo v:exception | endtry
try | echo maparg('<Space>') | catch | echo v:exception | endtry
try | echo maparg('<Space>y') | catch | echo v:exception | endtry
try | echo maparg('q') | catch | echo v:exception | endtry
try | echo maparg('w') | catch | echo v:exception | endtry
try | echo maparg('i') | catch | echo v:exception | endtry
try | echo maparg('x') | catch | echo v:exception | endtry
try | echo maparg('<F5>') | catch | echo v:exception | endtry
try | echo maparg('<C-B>') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap a b| catch | echo v:exception | endtry
try | nmap <buffer> a c| catch | echo v:exception | endtry
try | echo maparg('a','n') | catch | echo v:exception | endtry
try | echo maparg('a','n',0,1).buffer | catch | echo v:exception | endtry
try | echo mapcheck('a','n') | catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.rhs . v:val.buffer') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap a b| catch | echo v:exception | endtry
try | nnoremap <buffer> ab c| catch | echo v:exception | endtry
try | echo maparg('a','n') | catch | echo v:exception | endtry
try | echo mapcheck('a','n') | catch | echo v:exception | endtry
try | echo mapcheck('ab','n') | catch | echo v:exception | endtry
try | echo mapcheck('abc','n') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap ab b| catch | echo v:exception | endtry
try | nmap abc c| catch | echo v:exception | endtry
try | nmap abd d| catch | echo v:exception | endtry
try | echo mapcheck('a','n') | catch | echo v:exception | endtry
try | echo mapcheck('abc','n') | catch | echo v:exception | endtry
try | echo mapcheck('abcd','n') | catch | echo v:exception | endtry
try | echo mapcheck('abx','n') | catch | echo v:exception | endtry
try | echo maparg('ab','n') | catch | echo v:exception | endtry
try | echo maparg('abc','n') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap <C-a> b| catch | echo v:exception | endtry
try | nmap a <C-a>| catch | echo v:exception | endtry
try | echo maparg('<C-a>','n') | catch | echo v:exception | endtry
try | echo maparg('a','n') | catch | echo v:exception | endtry
try | echo F(maparg('<C-A>','n',0,1)) | catch | echo v:exception | endtry
try | echo hasmapto('<C-A>','n') | catch | echo v:exception | endtry
try | echo hasmapto('<C-a>','n') | catch | echo v:exception | endtry
try | echo hasmapto('','n') | catch | echo v:exception | endtry
try | echo mapcheck('<C-A>','n') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nnoremap <silent> <buffer> <nowait> <expr> ab getline(1)| catch | echo v:exception | endtry
try | nunmap <buffer> ab| catch | echo v:exception | endtry
try | echo F(maparg('ab','n',0,1)) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nnoremap <silent> <buffer> <nowait> <expr> ab getline(1)| catch | echo v:exception | endtry
try | execute 'let g:d = maparg("ab", "n", 0, 1)' | catch | echo v:exception | endtry
try | echo F(g:d) | catch | echo v:exception | endtry
try | execute 'mapclear | mapclear!' | catch | echo v:exception | endtry
try | execute 'mapclear <buffer>' | catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs') | catch | echo v:exception | endtry
try | echo mapset(g:d) | catch | echo v:exception | endtry
try | echo F(maparg('ab','n',0,1)) | catch | echo v:exception | endtry
try | echo mapset('n', 0, g:d) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | inoremap <C-a> <Esc>x<lt>y<Space>| catch | echo v:exception | endtry
try | execute 'let g:d = maparg("<C-a>", "i", 0, 1)' | catch | echo v:exception | endtry
try | echo F(g:d) | catch | echo v:exception | endtry
try | execute 'mapclear | mapclear!' | catch | echo v:exception | endtry
try | execute 'mapclear <buffer>' | catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs') | catch | echo v:exception | endtry
try | echo mapset(g:d) | catch | echo v:exception | endtry
try | echo F(maparg('<C-a>','i',0,1)) | catch | echo v:exception | endtry
try | echo mapset('i', 0, g:d) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | map <Leader>x <SID>f| catch | echo v:exception | endtry
try | execute 'let g:d = maparg("<Leader>x", "", 0, 1)' | catch | echo v:exception | endtry
try | echo F(g:d) | catch | echo v:exception | endtry
try | execute 'mapclear | mapclear!' | catch | echo v:exception | endtry
try | execute 'mapclear <buffer>' | catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs') | catch | echo v:exception | endtry
try | echo mapset(g:d) | catch | echo v:exception | endtry
try | echo F(maparg('<Leader>x','',0,1)) | catch | echo v:exception | endtry
try | echo mapset('', 0, g:d) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap q <Nop>| catch | echo v:exception | endtry
try | execute 'let g:d = maparg("q", "n", 0, 1)' | catch | echo v:exception | endtry
try | echo F(g:d) | catch | echo v:exception | endtry
try | execute 'mapclear | mapclear!' | catch | echo v:exception | endtry
try | execute 'mapclear <buffer>' | catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs') | catch | echo v:exception | endtry
try | echo mapset(g:d) | catch | echo v:exception | endtry
try | echo F(maparg('q','n',0,1)) | catch | echo v:exception | endtry
try | echo mapset('n', 0, g:d) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | cnoremap <F5> <C-R>=1<CR>| catch | echo v:exception | endtry
try | execute 'let g:d = maparg("<F5>", "c", 0, 1)' | catch | echo v:exception | endtry
try | echo F(g:d) | catch | echo v:exception | endtry
try | execute 'mapclear | mapclear!' | catch | echo v:exception | endtry
try | execute 'mapclear <buffer>' | catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs') | catch | echo v:exception | endtry
try | echo mapset(g:d) | catch | echo v:exception | endtry
try | echo F(maparg('<F5>','c',0,1)) | catch | echo v:exception | endtry
try | echo mapset('c', 0, g:d) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | vnoremap <S-Tab> <C-V><Esc>| catch | echo v:exception | endtry
try | execute 'let g:d = maparg("<S-Tab>", "v", 0, 1)' | catch | echo v:exception | endtry
try | echo F(g:d) | catch | echo v:exception | endtry
try | execute 'mapclear | mapclear!' | catch | echo v:exception | endtry
try | execute 'mapclear <buffer>' | catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs') | catch | echo v:exception | endtry
try | echo mapset(g:d) | catch | echo v:exception | endtry
try | echo F(maparg('<S-Tab>','v',0,1)) | catch | echo v:exception | endtry
try | echo mapset('v', 0, g:d) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | xnoremap <script> w b| catch | echo v:exception | endtry
try | execute 'let g:d = maparg("w", "x", 0, 1)' | catch | echo v:exception | endtry
try | echo F(g:d) | catch | echo v:exception | endtry
try | execute 'mapclear | mapclear!' | catch | echo v:exception | endtry
try | execute 'mapclear <buffer>' | catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs') | catch | echo v:exception | endtry
try | echo mapset(g:d) | catch | echo v:exception | endtry
try | echo F(maparg('w','x',0,1)) | catch | echo v:exception | endtry
try | echo mapset('x', 0, g:d) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | onoremap i <Plug>(x)| catch | echo v:exception | endtry
try | execute 'let g:d = maparg("i", "o", 0, 1)' | catch | echo v:exception | endtry
try | echo F(g:d) | catch | echo v:exception | endtry
try | execute 'mapclear | mapclear!' | catch | echo v:exception | endtry
try | execute 'mapclear <buffer>' | catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs') | catch | echo v:exception | endtry
try | echo mapset(g:d) | catch | echo v:exception | endtry
try | echo F(maparg('i','o',0,1)) | catch | echo v:exception | endtry
try | echo mapset('o', 0, g:d) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | snoremap <M-a> <Esc>| catch | echo v:exception | endtry
try | execute 'let g:d = maparg("<M-a>", "s", 0, 1)' | catch | echo v:exception | endtry
try | echo F(g:d) | catch | echo v:exception | endtry
try | execute 'mapclear | mapclear!' | catch | echo v:exception | endtry
try | execute 'mapclear <buffer>' | catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs') | catch | echo v:exception | endtry
try | echo mapset(g:d) | catch | echo v:exception | endtry
try | echo F(maparg('<M-a>','s',0,1)) | catch | echo v:exception | endtry
try | echo mapset('s', 0, g:d) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | lnoremap a b| catch | echo v:exception | endtry
try | execute 'let g:d = maparg("a", "l", 0, 1)' | catch | echo v:exception | endtry
try | echo F(g:d) | catch | echo v:exception | endtry
try | execute 'mapclear | mapclear!' | catch | echo v:exception | endtry
try | execute 'mapclear <buffer>' | catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs') | catch | echo v:exception | endtry
try | echo mapset(g:d) | catch | echo v:exception | endtry
try | echo F(maparg('a','l',0,1)) | catch | echo v:exception | endtry
try | echo mapset('l', 0, g:d) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | map! <C-b> <Left>| catch | echo v:exception | endtry
try | execute 'let g:d = maparg("<C-b>", "", 0, 1)' | catch | echo v:exception | endtry
try | echo F(g:d) | catch | echo v:exception | endtry
try | execute 'mapclear | mapclear!' | catch | echo v:exception | endtry
try | execute 'mapclear <buffer>' | catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs') | catch | echo v:exception | endtry
try | echo mapset(g:d) | catch | echo v:exception | endtry
try | echo F(maparg('<C-b>','',0,1)) | catch | echo v:exception | endtry
try | echo mapset('', 0, g:d) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | tnoremap <Esc> <C-\><C-N>| catch | echo v:exception | endtry
try | execute 'let g:d = maparg("<Esc>", "t", 0, 1)' | catch | echo v:exception | endtry
try | echo F(g:d) | catch | echo v:exception | endtry
try | execute 'mapclear | mapclear!' | catch | echo v:exception | endtry
try | execute 'mapclear <buffer>' | catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs') | catch | echo v:exception | endtry
try | echo mapset(g:d) | catch | echo v:exception | endtry
try | echo F(maparg('<Esc>','t',0,1)) | catch | echo v:exception | endtry
try | echo mapset('t', 0, g:d) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap <Space> x| catch | echo v:exception | endtry
try | execute 'let g:d = maparg("<Space>", "n", 0, 1)' | catch | echo v:exception | endtry
try | echo F(g:d) | catch | echo v:exception | endtry
try | execute 'mapclear | mapclear!' | catch | echo v:exception | endtry
try | execute 'mapclear <buffer>' | catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs') | catch | echo v:exception | endtry
try | echo mapset(g:d) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>','n',0,1)) | catch | echo v:exception | endtry
try | echo mapset('n', 0, g:d) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap <buffer> <Space>y x y| catch | echo v:exception | endtry
try | execute 'let g:d = maparg("<Space>y", "n", 0, 1)' | catch | echo v:exception | endtry
try | echo F(g:d) | catch | echo v:exception | endtry
try | execute 'mapclear | mapclear!' | catch | echo v:exception | endtry
try | execute 'mapclear <buffer>' | catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs') | catch | echo v:exception | endtry
try | echo mapset(g:d) | catch | echo v:exception | endtry
try | echo F(maparg('<Space>y','n',0,1)) | catch | echo v:exception | endtry
try | echo mapset('n', 0, g:d) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap a b| catch | echo v:exception | endtry
try | nmap <buffer> a c| catch | echo v:exception | endtry
try | execute 'let g:d = maparg("a", "n", 0, 1)' | catch | echo v:exception | endtry
try | execute 'let g:e = deepcopy(g:d)' | catch | echo v:exception | endtry
try | echo mapset(g:d) | catch | echo v:exception | endtry
try | echo F(maparg('a','n',0,1)) | catch | echo v:exception | endtry
try | execute 'let g:e.rhs = "zz"' | catch | echo v:exception | endtry
try | echo mapset('n', 0, g:e) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
try | execute 'let g:e.mode = "i"' | catch | echo v:exception | endtry
try | echo mapset(g:e) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap a b| catch | echo v:exception | endtry
try | echo mapset({}) | catch | echo v:exception | endtry
try | echo mapset({'lhs': 'q'}) | catch | echo v:exception | endtry
try | echo mapset({'lhs': 'q', 'lhsraw': 'q'}) | catch | echo v:exception | endtry
try | echo mapset({'lhs': 'q', 'lhsraw': 'q', 'rhs': 'x'}) | catch | echo v:exception | endtry
try | echo mapset('n', 0, {'lhs': 'q', 'lhsraw': 'q', 'rhs': 'x'}) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
try | echo mapset('n', 0, 5) | catch | echo v:exception | endtry
try | echo mapset('n', 0) | catch | echo v:exception | endtry
try | echo mapset(5) | catch | echo v:exception | endtry
try | echo mapset('n', 0, {'lhs': 'q', 'lhsraw': 'q', 'rhs': 'x', 'mode': 'i'}) | catch | echo v:exception | endtry
try | echo map(maplist(), 'F(v:val)') | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | nmap a b| catch | echo v:exception | endtry
try | echo maparg() | catch | echo v:exception | endtry
try | echo maparg(1) | catch | echo v:exception | endtry
try | echo maparg('a', 1) | catch | echo v:exception | endtry
try | echo maparg('a', 'n', 'x') | catch | echo v:exception | endtry
try | echo maparg('a', 'n', 0, 'x') | catch | echo v:exception | endtry
try | echo maparg([], 'n') | catch | echo v:exception | endtry
try | echo maparg('a', []) | catch | echo v:exception | endtry
try | echo mapcheck() | catch | echo v:exception | endtry
try | echo mapcheck([]) | catch | echo v:exception | endtry
try | echo hasmapto() | catch | echo v:exception | endtry
try | echo hasmapto([]) | catch | echo v:exception | endtry
try | echo hasmapto('a', []) | catch | echo v:exception | endtry
try | echo maplist(5) | catch | echo v:exception | endtry
try | echo maplist([]) | catch | echo v:exception | endtry
try | echo maparg('a','n',1) | catch | echo v:exception | endtry
try | echo maparg('a','n',1,1) | catch | echo v:exception | endtry
try | echo mapcheck('a','n',1) | catch | echo v:exception | endtry
try | echo hasmapto('b','n',1) | catch | echo v:exception | endtry
try | echo maplist(1) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | iabbrev ab xyz| catch | echo v:exception | endtry
try | cabbrev <buffer> cc 2| catch | echo v:exception | endtry
try | noreabbrev <expr> ee "e"| catch | echo v:exception | endtry
try | echo maparg('ab','i',1) | catch | echo v:exception | endtry
try | echo maparg('ab','i',0) | catch | echo v:exception | endtry
try | echo maparg('ab','',1) | catch | echo v:exception | endtry
try | echo maparg('cc','c',1) | catch | echo v:exception | endtry
try | echo F(maparg('ab','i',1,1)) | catch | echo v:exception | endtry
try | echo F(maparg('cc','c',1,1)) | catch | echo v:exception | endtry
try | echo F(maparg('ee','!',1,1)) | catch | echo v:exception | endtry
try | echo F(maparg('ee','i',1,1)) | catch | echo v:exception | endtry
try | echo mapcheck('a','i',1) | catch | echo v:exception | endtry
try | echo mapcheck('c','c',1) | catch | echo v:exception | endtry
try | echo hasmapto('xyz','i',1) | catch | echo v:exception | endtry
try | echo hasmapto('xyz','i',0) | catch | echo v:exception | endtry
try | echo hasmapto('2','c',1) | catch | echo v:exception | endtry
try | echo map(maplist(1), 'F(v:val)') | catch | echo v:exception | endtry
try | echo map(maplist(0), 'F(v:val)') | catch | echo v:exception | endtry
try | echo map(maplist(), 'v:val.lhs') | catch | echo v:exception | endtry
try | echo len(maplist(1)) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
function! F(d)
  let r = []
  for k in sort(keys(a:d))
    if 1
      call add(r, k . '=' . string(a:d[k]))
    endif
  endfor
  return join(r, ' ')
endfunction
try | iabbrev ab xyz| catch | echo v:exception | endtry
try | execute 'let g:d = maparg("ab", "i", 1, 1)' | catch | echo v:exception | endtry
try | execute 'iunabbrev ab' | catch | echo v:exception | endtry
try | echo len(maplist(1)) | catch | echo v:exception | endtry
try | echo mapset(g:d) | catch | echo v:exception | endtry
try | echo F(maparg('ab','i',1,1)) | catch | echo v:exception | endtry
try | execute 'iunabbrev ab' | catch | echo v:exception | endtry
try | echo mapset('i', 1, g:d) | catch | echo v:exception | endtry
try | echo F(maparg('ab','i',1,1)) | catch | echo v:exception | endtry
try | echo len(maplist()) | catch | echo v:exception | endtry