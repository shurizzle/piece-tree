let g:r = []
function! Cap()
  call add(g:r, getcmdline())
  return ''
endfunction
cnoremap <expr> <F2> Cap()
let names = ['sp ace', 'a$b', 'a*b', 'a?b', 'a[b', 'a{b', 'a}b', 'a`b', 'a%b', 'a#b', 'a''b', 'a"b', 'a|b', 'a\\b', 'a<b', 'a>b', 'a!b', 'a;b', 'a&b', 'a(b', 'a)b', 'a,b', 'a=b', '~a', '+a', '-a', '@a', 'a^b', 'a:b', '  lead', '>a', 'a b  c', 'a.b']
let i = 0
for f in names
  let i += 1
  call mkdir('d' . i)
  call writefile([], 'd' . i . '/' . f)
  call mkdir('d' . i . '/' . f . 'D')
  for pre in [':e d', ':sp d', ':cd d', ':w >> d', ':r d', ':e +1 d', ':sil e d', ':!ls d', ':!echo d']
    silent call feedkeys(pre . i . "/\<Tab>\<F2>\<Esc>", 'tx')
  endfor
endfor
let k = 0
for f in names
  echo string(f) g:r[k : k + 8]
  let k += 9
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, getcmdline())
  return ''
endfunction
cnoremap <expr> <F2> Cap()
set ts=4 sw=2 so=3 bg=light
for l in [':set ts=', ':set sw=', ':set ts+=', ':set so=', ':set bg=', ':setl sw=', ':setg so=', ':silent set sw=', ':set ts=4 sw=', ':set sw=2 ts=', ':set nu=', ':set ts=4']
  silent call feedkeys(l . "\<Tab>\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, getcmdline())
  return ''
endfunction
cnoremap <expr> <F2> Cap()
set shell=/bin/a\ b
set wildignore=a\ b,c,d
for l in [':set shell=', ':set wildignore=', ':set wildignore+=', ':setl wildignore=', ':set wildignore=a']
  silent call feedkeys(l . "\<Tab>\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, getcmdline())
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in [':set fo=tq', ':set ww=b,', ':set wim=lo', ':set mouse=an', ':set bs=in', ':set wim=full,l', ':set shm=tT', ':set scl=y', ':set bg=l', ':set ff=d', ':set cpo=aB', ':set wop=pu', ':set ts=4']
  silent call feedkeys(l . "\<Tab>\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor

