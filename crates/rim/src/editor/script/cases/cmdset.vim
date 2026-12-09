echo setcmdline('x')
echo setcmdpos(2)
echo getcmdscreenpos()
echo getcmdprompt()
echo wildmenumode()
"---
echo setcmdline('x', 0)
"---
echo setcmdline('x', -2)
"---
echo setcmdline('x', 'a')
"---
echo setcmdpos('a')
"---
echo setcmdpos(0)
echo setcmdpos(-3)
"---
cnoremap <expr> <F2> Cap()
function! Cap()
  let g:q = [setcmdline('"héllo', 5), getcmdline(), getcmdpos(), getcmdscreenpos(), setcmdpos(2), getcmdpos(), getcmdscreenpos(), setcmdpos(0), getcmdpos()]
  return ''
endfunction
silent call feedkeys(":\"abc\<F2>\<CR>", 'tx')
echo g:q
"---
cnoremap <expr> <F2> Cap()
function! Cap()
  let g:q = [setcmdline('"héllo', 5), getcmdline(), getcmdpos(), setcmdpos(2)]
  return 'XY'
endfunction
silent call feedkeys(":\"abc\<F2>\<CR>", 'tx')
echo g:q
echo histget(':', -1)
"---
cnoremap <expr> <F2> Cap()
function! Cap()
  let g:q = [setcmdline('"abc'), getcmdline(), getcmdpos()]
  return ''
endfunction
silent call feedkeys(":\<F2>Z\<CR>", 'tx')
echo g:q
echo histget(':', -1)
"---
cnoremap <expr> <F2> Cap()
function! Cap()
  let g:q = [setcmdline('"ab', 99), getcmdpos(), setcmdline('"ab', 1), getcmdpos(), setcmdline('', 5), getcmdpos()]
  return ''
endfunction
silent call feedkeys(":x\<F2>\<Esc>", 'tx')
echo g:q
"---
let g:n = []
autocmd CmdlineChanged : call add(g:n, getcmdline())
cnoremap <expr> <F2> Cap()
function! Cap()
  call setcmdline('zz')
  return ''
endfunction
silent call feedkeys(":a\<F2>\<Esc>", 'tx')
echo g:n
"---
let g:l = []
autocmd CmdlineLeave : call add(g:l, [getcmdline(), getcmdpos()])
cnoremap <expr> <F2> Cap()
function! Cap()
  let g:q = [setcmdline('"hello', 5), setcmdpos(2), getcmdpos()]
  return 'XY'
endfunction
silent call feedkeys(":\"abc\<F2>\<CR>", 'tx')
echo g:q g:l
"---
let g:l = []
autocmd CmdlineChanged : call add(g:l, [getcmdline(), getcmdpos()])
cnoremap <expr> <F2> Cap()
function! Cap()
  let g:q = [setcmdpos(2), getcmdpos()]
  return 'XY'
endfunction
silent call feedkeys(":\"abc\<F2>\<Esc>", 'tx')
echo g:q g:l
