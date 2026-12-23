let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['append ', 'append x', 'append x ', 'append x y', 'append! x', 'append +1 x', 'append $H', '1,3append x', 'append x|e y', 'append x|', 'append g:a', 'append &l', 'append x=y', 'append /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['abbreviate ', 'abbreviate x', 'abbreviate x ', 'abbreviate x y', 'abbreviate! x', 'abbreviate +1 x', 'abbreviate $H', '1,3abbreviate x', 'abbreviate x|e y', 'abbreviate x|', 'abbreviate g:a', 'abbreviate &l', 'abbreviate x=y', 'abbreviate /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['abclear ', 'abclear x', 'abclear x ', 'abclear x y', 'abclear! x', 'abclear +1 x', 'abclear $H', '1,3abclear x', 'abclear x|e y', 'abclear x|', 'abclear g:a', 'abclear &l', 'abclear x=y', 'abclear /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['aboveleft ', 'aboveleft x', 'aboveleft x ', 'aboveleft x y', 'aboveleft! x', 'aboveleft +1 x', 'aboveleft $H', '1,3aboveleft x', 'aboveleft x|e y', 'aboveleft x|', 'aboveleft g:a', 'aboveleft &l', 'aboveleft x=y', 'aboveleft /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['all ', 'all x', 'all x ', 'all x y', 'all! x', 'all +1 x', 'all $H', '1,3all x', 'all x|e y', 'all x|', 'all g:a', 'all &l', 'all x=y', 'all /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['args ', 'args x', 'args x ', 'args x y', 'args! x', 'args +1 x', 'args $H', '1,3args x', 'args x|e y', 'args x|', 'args g:a', 'args &l', 'args x=y', 'args /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['argadd ', 'argadd x', 'argadd x ', 'argadd x y', 'argadd! x', 'argadd +1 x', 'argadd $H', '1,3argadd x', 'argadd x|e y', 'argadd x|', 'argadd g:a', 'argadd &l', 'argadd x=y', 'argadd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['argdelete ', 'argdelete x', 'argdelete x ', 'argdelete x y', 'argdelete! x', 'argdelete +1 x', 'argdelete $H', '1,3argdelete x', 'argdelete x|e y', 'argdelete x|', 'argdelete g:a', 'argdelete &l', 'argdelete x=y', 'argdelete /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['argdo ', 'argdo x', 'argdo x ', 'argdo x y', 'argdo! x', 'argdo +1 x', 'argdo $H', '1,3argdo x', 'argdo x|e y', 'argdo x|', 'argdo g:a', 'argdo &l', 'argdo x=y', 'argdo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['argdedupe ', 'argdedupe x', 'argdedupe x ', 'argdedupe x y', 'argdedupe! x', 'argdedupe +1 x', 'argdedupe $H', '1,3argdedupe x', 'argdedupe x|e y', 'argdedupe x|', 'argdedupe g:a', 'argdedupe &l', 'argdedupe x=y', 'argdedupe /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['argedit ', 'argedit x', 'argedit x ', 'argedit x y', 'argedit! x', 'argedit +1 x', 'argedit $H', '1,3argedit x', 'argedit x|e y', 'argedit x|', 'argedit g:a', 'argedit &l', 'argedit x=y', 'argedit /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['argglobal ', 'argglobal x', 'argglobal x ', 'argglobal x y', 'argglobal! x', 'argglobal +1 x', 'argglobal $H', '1,3argglobal x', 'argglobal x|e y', 'argglobal x|', 'argglobal g:a', 'argglobal &l', 'argglobal x=y', 'argglobal /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['arglocal ', 'arglocal x', 'arglocal x ', 'arglocal x y', 'arglocal! x', 'arglocal +1 x', 'arglocal $H', '1,3arglocal x', 'arglocal x|e y', 'arglocal x|', 'arglocal g:a', 'arglocal &l', 'arglocal x=y', 'arglocal /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['argument ', 'argument x', 'argument x ', 'argument x y', 'argument! x', 'argument +1 x', 'argument $H', '1,3argument x', 'argument x|e y', 'argument x|', 'argument g:a', 'argument &l', 'argument x=y', 'argument /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ascii ', 'ascii x', 'ascii x ', 'ascii x y', 'ascii! x', 'ascii +1 x', 'ascii $H', '1,3ascii x', 'ascii x|e y', 'ascii x|', 'ascii g:a', 'ascii &l', 'ascii x=y', 'ascii /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['autocmd ', 'autocmd x', 'autocmd x ', 'autocmd x y', 'autocmd! x', 'autocmd +1 x', 'autocmd $H', '1,3autocmd x', 'autocmd x|e y', 'autocmd x|', 'autocmd g:a', 'autocmd &l', 'autocmd x=y', 'autocmd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['augroup ', 'augroup x', 'augroup x ', 'augroup x y', 'augroup! x', 'augroup +1 x', 'augroup $H', '1,3augroup x', 'augroup x|e y', 'augroup x|', 'augroup g:a', 'augroup &l', 'augroup x=y', 'augroup /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['buffer ', 'buffer x', 'buffer x ', 'buffer x y', 'buffer! x', 'buffer +1 x', 'buffer $H', '1,3buffer x', 'buffer x|e y', 'buffer x|', 'buffer g:a', 'buffer &l', 'buffer x=y', 'buffer /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['bNext ', 'bNext x', 'bNext x ', 'bNext x y', 'bNext! x', 'bNext +1 x', 'bNext $H', '1,3bNext x', 'bNext x|e y', 'bNext x|', 'bNext g:a', 'bNext &l', 'bNext x=y', 'bNext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ball ', 'ball x', 'ball x ', 'ball x y', 'ball! x', 'ball +1 x', 'ball $H', '1,3ball x', 'ball x|e y', 'ball x|', 'ball g:a', 'ball &l', 'ball x=y', 'ball /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['badd ', 'badd x', 'badd x ', 'badd x y', 'badd! x', 'badd +1 x', 'badd $H', '1,3badd x', 'badd x|e y', 'badd x|', 'badd g:a', 'badd &l', 'badd x=y', 'badd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['balt ', 'balt x', 'balt x ', 'balt x y', 'balt! x', 'balt +1 x', 'balt $H', '1,3balt x', 'balt x|e y', 'balt x|', 'balt g:a', 'balt &l', 'balt x=y', 'balt /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['bcd ', 'bcd x', 'bcd x ', 'bcd x y', 'bcd! x', 'bcd +1 x', 'bcd $H', '1,3bcd x', 'bcd x|e y', 'bcd x|', 'bcd g:a', 'bcd &l', 'bcd x=y', 'bcd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['bchdir ', 'bchdir x', 'bchdir x ', 'bchdir x y', 'bchdir! x', 'bchdir +1 x', 'bchdir $H', '1,3bchdir x', 'bchdir x|e y', 'bchdir x|', 'bchdir g:a', 'bchdir &l', 'bchdir x=y', 'bchdir /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['bdelete ', 'bdelete x', 'bdelete x ', 'bdelete x y', 'bdelete! x', 'bdelete +1 x', 'bdelete $H', '1,3bdelete x', 'bdelete x|e y', 'bdelete x|', 'bdelete g:a', 'bdelete &l', 'bdelete x=y', 'bdelete /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['belowright ', 'belowright x', 'belowright x ', 'belowright x y', 'belowright! x', 'belowright +1 x', 'belowright $H', '1,3belowright x', 'belowright x|e y', 'belowright x|', 'belowright g:a', 'belowright &l', 'belowright x=y', 'belowright /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['bfirst ', 'bfirst x', 'bfirst x ', 'bfirst x y', 'bfirst! x', 'bfirst +1 x', 'bfirst $H', '1,3bfirst x', 'bfirst x|e y', 'bfirst x|', 'bfirst g:a', 'bfirst &l', 'bfirst x=y', 'bfirst /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['blast ', 'blast x', 'blast x ', 'blast x y', 'blast! x', 'blast +1 x', 'blast $H', '1,3blast x', 'blast x|e y', 'blast x|', 'blast g:a', 'blast &l', 'blast x=y', 'blast /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['bmodified ', 'bmodified x', 'bmodified x ', 'bmodified x y', 'bmodified! x', 'bmodified +1 x', 'bmodified $H', '1,3bmodified x', 'bmodified x|e y', 'bmodified x|', 'bmodified g:a', 'bmodified &l', 'bmodified x=y', 'bmodified /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['bnext ', 'bnext x', 'bnext x ', 'bnext x y', 'bnext! x', 'bnext +1 x', 'bnext $H', '1,3bnext x', 'bnext x|e y', 'bnext x|', 'bnext g:a', 'bnext &l', 'bnext x=y', 'bnext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['botright ', 'botright x', 'botright x ', 'botright x y', 'botright! x', 'botright +1 x', 'botright $H', '1,3botright x', 'botright x|e y', 'botright x|', 'botright g:a', 'botright &l', 'botright x=y', 'botright /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['bprevious ', 'bprevious x', 'bprevious x ', 'bprevious x y', 'bprevious! x', 'bprevious +1 x', 'bprevious $H', '1,3bprevious x', 'bprevious x|e y', 'bprevious x|', 'bprevious g:a', 'bprevious &l', 'bprevious x=y', 'bprevious /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['brewind ', 'brewind x', 'brewind x ', 'brewind x y', 'brewind! x', 'brewind +1 x', 'brewind $H', '1,3brewind x', 'brewind x|e y', 'brewind x|', 'brewind g:a', 'brewind &l', 'brewind x=y', 'brewind /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['break ', 'break x', 'break x ', 'break x y', 'break! x', 'break +1 x', 'break $H', '1,3break x', 'break x|e y', 'break x|', 'break g:a', 'break &l', 'break x=y', 'break /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['breakadd ', 'breakadd x', 'breakadd x ', 'breakadd x y', 'breakadd! x', 'breakadd +1 x', 'breakadd $H', '1,3breakadd x', 'breakadd x|e y', 'breakadd x|', 'breakadd g:a', 'breakadd &l', 'breakadd x=y', 'breakadd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['breakdel ', 'breakdel x', 'breakdel x ', 'breakdel x y', 'breakdel! x', 'breakdel +1 x', 'breakdel $H', '1,3breakdel x', 'breakdel x|e y', 'breakdel x|', 'breakdel g:a', 'breakdel &l', 'breakdel x=y', 'breakdel /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['breaklist ', 'breaklist x', 'breaklist x ', 'breaklist x y', 'breaklist! x', 'breaklist +1 x', 'breaklist $H', '1,3breaklist x', 'breaklist x|e y', 'breaklist x|', 'breaklist g:a', 'breaklist &l', 'breaklist x=y', 'breaklist /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['browse ', 'browse x', 'browse x ', 'browse x y', 'browse! x', 'browse +1 x', 'browse $H', '1,3browse x', 'browse x|e y', 'browse x|', 'browse g:a', 'browse &l', 'browse x=y', 'browse /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['buffers ', 'buffers x', 'buffers x ', 'buffers x y', 'buffers! x', 'buffers +1 x', 'buffers $H', '1,3buffers x', 'buffers x|e y', 'buffers x|', 'buffers g:a', 'buffers &l', 'buffers x=y', 'buffers /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['bufdo ', 'bufdo x', 'bufdo x ', 'bufdo x y', 'bufdo! x', 'bufdo +1 x', 'bufdo $H', '1,3bufdo x', 'bufdo x|e y', 'bufdo x|', 'bufdo g:a', 'bufdo &l', 'bufdo x=y', 'bufdo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['bunload ', 'bunload x', 'bunload x ', 'bunload x y', 'bunload! x', 'bunload +1 x', 'bunload $H', '1,3bunload x', 'bunload x|e y', 'bunload x|', 'bunload g:a', 'bunload &l', 'bunload x=y', 'bunload /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['bwipeout ', 'bwipeout x', 'bwipeout x ', 'bwipeout x y', 'bwipeout! x', 'bwipeout +1 x', 'bwipeout $H', '1,3bwipeout x', 'bwipeout x|e y', 'bwipeout x|', 'bwipeout g:a', 'bwipeout &l', 'bwipeout x=y', 'bwipeout /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['change ', 'change x', 'change x ', 'change x y', 'change! x', 'change +1 x', 'change $H', '1,3change x', 'change x|e y', 'change x|', 'change g:a', 'change &l', 'change x=y', 'change /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cNext ', 'cNext x', 'cNext x ', 'cNext x y', 'cNext! x', 'cNext +1 x', 'cNext $H', '1,3cNext x', 'cNext x|e y', 'cNext x|', 'cNext g:a', 'cNext &l', 'cNext x=y', 'cNext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cNfile ', 'cNfile x', 'cNfile x ', 'cNfile x y', 'cNfile! x', 'cNfile +1 x', 'cNfile $H', '1,3cNfile x', 'cNfile x|e y', 'cNfile x|', 'cNfile g:a', 'cNfile &l', 'cNfile x=y', 'cNfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cabbrev ', 'cabbrev x', 'cabbrev x ', 'cabbrev x y', 'cabbrev! x', 'cabbrev +1 x', 'cabbrev $H', '1,3cabbrev x', 'cabbrev x|e y', 'cabbrev x|', 'cabbrev g:a', 'cabbrev &l', 'cabbrev x=y', 'cabbrev /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cabclear ', 'cabclear x', 'cabclear x ', 'cabclear x y', 'cabclear! x', 'cabclear +1 x', 'cabclear $H', '1,3cabclear x', 'cabclear x|e y', 'cabclear x|', 'cabclear g:a', 'cabclear &l', 'cabclear x=y', 'cabclear /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cabove ', 'cabove x', 'cabove x ', 'cabove x y', 'cabove! x', 'cabove +1 x', 'cabove $H', '1,3cabove x', 'cabove x|e y', 'cabove x|', 'cabove g:a', 'cabove &l', 'cabove x=y', 'cabove /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['caddbuffer ', 'caddbuffer x', 'caddbuffer x ', 'caddbuffer x y', 'caddbuffer! x', 'caddbuffer +1 x', 'caddbuffer $H', '1,3caddbuffer x', 'caddbuffer x|e y', 'caddbuffer x|', 'caddbuffer g:a', 'caddbuffer &l', 'caddbuffer x=y', 'caddbuffer /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['caddexpr ', 'caddexpr x', 'caddexpr x ', 'caddexpr x y', 'caddexpr! x', 'caddexpr +1 x', 'caddexpr $H', '1,3caddexpr x', 'caddexpr x|e y', 'caddexpr x|', 'caddexpr g:a', 'caddexpr &l', 'caddexpr x=y', 'caddexpr /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['caddfile ', 'caddfile x', 'caddfile x ', 'caddfile x y', 'caddfile! x', 'caddfile +1 x', 'caddfile $H', '1,3caddfile x', 'caddfile x|e y', 'caddfile x|', 'caddfile g:a', 'caddfile &l', 'caddfile x=y', 'caddfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cafter ', 'cafter x', 'cafter x ', 'cafter x y', 'cafter! x', 'cafter +1 x', 'cafter $H', '1,3cafter x', 'cafter x|e y', 'cafter x|', 'cafter g:a', 'cafter &l', 'cafter x=y', 'cafter /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['call ', 'call x', 'call x ', 'call x y', 'call! x', 'call +1 x', 'call $H', '1,3call x', 'call x|e y', 'call x|', 'call g:a', 'call &l', 'call x=y', 'call /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['catch ', 'catch x', 'catch x ', 'catch x y', 'catch! x', 'catch +1 x', 'catch $H', '1,3catch x', 'catch x|e y', 'catch x|', 'catch g:a', 'catch &l', 'catch x=y', 'catch /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cbuffer ', 'cbuffer x', 'cbuffer x ', 'cbuffer x y', 'cbuffer! x', 'cbuffer +1 x', 'cbuffer $H', '1,3cbuffer x', 'cbuffer x|e y', 'cbuffer x|', 'cbuffer g:a', 'cbuffer &l', 'cbuffer x=y', 'cbuffer /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cbefore ', 'cbefore x', 'cbefore x ', 'cbefore x y', 'cbefore! x', 'cbefore +1 x', 'cbefore $H', '1,3cbefore x', 'cbefore x|e y', 'cbefore x|', 'cbefore g:a', 'cbefore &l', 'cbefore x=y', 'cbefore /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cbelow ', 'cbelow x', 'cbelow x ', 'cbelow x y', 'cbelow! x', 'cbelow +1 x', 'cbelow $H', '1,3cbelow x', 'cbelow x|e y', 'cbelow x|', 'cbelow g:a', 'cbelow &l', 'cbelow x=y', 'cbelow /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cbottom ', 'cbottom x', 'cbottom x ', 'cbottom x y', 'cbottom! x', 'cbottom +1 x', 'cbottom $H', '1,3cbottom x', 'cbottom x|e y', 'cbottom x|', 'cbottom g:a', 'cbottom &l', 'cbottom x=y', 'cbottom /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cc ', 'cc x', 'cc x ', 'cc x y', 'cc! x', 'cc +1 x', 'cc $H', '1,3cc x', 'cc x|e y', 'cc x|', 'cc g:a', 'cc &l', 'cc x=y', 'cc /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cclose ', 'cclose x', 'cclose x ', 'cclose x y', 'cclose! x', 'cclose +1 x', 'cclose $H', '1,3cclose x', 'cclose x|e y', 'cclose x|', 'cclose g:a', 'cclose &l', 'cclose x=y', 'cclose /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cd ', 'cd x', 'cd x ', 'cd x y', 'cd! x', 'cd +1 x', 'cd $H', '1,3cd x', 'cd x|e y', 'cd x|', 'cd g:a', 'cd &l', 'cd x=y', 'cd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cdo ', 'cdo x', 'cdo x ', 'cdo x y', 'cdo! x', 'cdo +1 x', 'cdo $H', '1,3cdo x', 'cdo x|e y', 'cdo x|', 'cdo g:a', 'cdo &l', 'cdo x=y', 'cdo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['center ', 'center x', 'center x ', 'center x y', 'center! x', 'center +1 x', 'center $H', '1,3center x', 'center x|e y', 'center x|', 'center g:a', 'center &l', 'center x=y', 'center /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cexpr ', 'cexpr x', 'cexpr x ', 'cexpr x y', 'cexpr! x', 'cexpr +1 x', 'cexpr $H', '1,3cexpr x', 'cexpr x|e y', 'cexpr x|', 'cexpr g:a', 'cexpr &l', 'cexpr x=y', 'cexpr /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cfile ', 'cfile x', 'cfile x ', 'cfile x y', 'cfile! x', 'cfile +1 x', 'cfile $H', '1,3cfile x', 'cfile x|e y', 'cfile x|', 'cfile g:a', 'cfile &l', 'cfile x=y', 'cfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cfdo ', 'cfdo x', 'cfdo x ', 'cfdo x y', 'cfdo! x', 'cfdo +1 x', 'cfdo $H', '1,3cfdo x', 'cfdo x|e y', 'cfdo x|', 'cfdo g:a', 'cfdo &l', 'cfdo x=y', 'cfdo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cfirst ', 'cfirst x', 'cfirst x ', 'cfirst x y', 'cfirst! x', 'cfirst +1 x', 'cfirst $H', '1,3cfirst x', 'cfirst x|e y', 'cfirst x|', 'cfirst g:a', 'cfirst &l', 'cfirst x=y', 'cfirst /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cgetfile ', 'cgetfile x', 'cgetfile x ', 'cgetfile x y', 'cgetfile! x', 'cgetfile +1 x', 'cgetfile $H', '1,3cgetfile x', 'cgetfile x|e y', 'cgetfile x|', 'cgetfile g:a', 'cgetfile &l', 'cgetfile x=y', 'cgetfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cgetbuffer ', 'cgetbuffer x', 'cgetbuffer x ', 'cgetbuffer x y', 'cgetbuffer! x', 'cgetbuffer +1 x', 'cgetbuffer $H', '1,3cgetbuffer x', 'cgetbuffer x|e y', 'cgetbuffer x|', 'cgetbuffer g:a', 'cgetbuffer &l', 'cgetbuffer x=y', 'cgetbuffer /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cgetexpr ', 'cgetexpr x', 'cgetexpr x ', 'cgetexpr x y', 'cgetexpr! x', 'cgetexpr +1 x', 'cgetexpr $H', '1,3cgetexpr x', 'cgetexpr x|e y', 'cgetexpr x|', 'cgetexpr g:a', 'cgetexpr &l', 'cgetexpr x=y', 'cgetexpr /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['chdir ', 'chdir x', 'chdir x ', 'chdir x y', 'chdir! x', 'chdir +1 x', 'chdir $H', '1,3chdir x', 'chdir x|e y', 'chdir x|', 'chdir g:a', 'chdir &l', 'chdir x=y', 'chdir /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['changes ', 'changes x', 'changes x ', 'changes x y', 'changes! x', 'changes +1 x', 'changes $H', '1,3changes x', 'changes x|e y', 'changes x|', 'changes g:a', 'changes &l', 'changes x=y', 'changes /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['checkhealth ', 'checkhealth x', 'checkhealth x ', 'checkhealth x y', 'checkhealth! x', 'checkhealth +1 x', 'checkhealth $H', '1,3checkhealth x', 'checkhealth x|e y', 'checkhealth x|', 'checkhealth g:a', 'checkhealth &l', 'checkhealth x=y', 'checkhealth /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['checkpath ', 'checkpath x', 'checkpath x ', 'checkpath x y', 'checkpath! x', 'checkpath +1 x', 'checkpath $H', '1,3checkpath x', 'checkpath x|e y', 'checkpath x|', 'checkpath g:a', 'checkpath &l', 'checkpath x=y', 'checkpath /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['checktime ', 'checktime x', 'checktime x ', 'checktime x y', 'checktime! x', 'checktime +1 x', 'checktime $H', '1,3checktime x', 'checktime x|e y', 'checktime x|', 'checktime g:a', 'checktime &l', 'checktime x=y', 'checktime /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['chistory ', 'chistory x', 'chistory x ', 'chistory x y', 'chistory! x', 'chistory +1 x', 'chistory $H', '1,3chistory x', 'chistory x|e y', 'chistory x|', 'chistory g:a', 'chistory &l', 'chistory x=y', 'chistory /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['clist ', 'clist x', 'clist x ', 'clist x y', 'clist! x', 'clist +1 x', 'clist $H', '1,3clist x', 'clist x|e y', 'clist x|', 'clist g:a', 'clist &l', 'clist x=y', 'clist /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['clast ', 'clast x', 'clast x ', 'clast x y', 'clast! x', 'clast +1 x', 'clast $H', '1,3clast x', 'clast x|e y', 'clast x|', 'clast g:a', 'clast &l', 'clast x=y', 'clast /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['close ', 'close x', 'close x ', 'close x y', 'close! x', 'close +1 x', 'close $H', '1,3close x', 'close x|e y', 'close x|', 'close g:a', 'close &l', 'close x=y', 'close /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['clearjumps ', 'clearjumps x', 'clearjumps x ', 'clearjumps x y', 'clearjumps! x', 'clearjumps +1 x', 'clearjumps $H', '1,3clearjumps x', 'clearjumps x|e y', 'clearjumps x|', 'clearjumps g:a', 'clearjumps &l', 'clearjumps x=y', 'clearjumps /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cmap ', 'cmap x', 'cmap x ', 'cmap x y', 'cmap! x', 'cmap +1 x', 'cmap $H', '1,3cmap x', 'cmap x|e y', 'cmap x|', 'cmap g:a', 'cmap &l', 'cmap x=y', 'cmap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cmapclear ', 'cmapclear x', 'cmapclear x ', 'cmapclear x y', 'cmapclear! x', 'cmapclear +1 x', 'cmapclear $H', '1,3cmapclear x', 'cmapclear x|e y', 'cmapclear x|', 'cmapclear g:a', 'cmapclear &l', 'cmapclear x=y', 'cmapclear /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cnext ', 'cnext x', 'cnext x ', 'cnext x y', 'cnext! x', 'cnext +1 x', 'cnext $H', '1,3cnext x', 'cnext x|e y', 'cnext x|', 'cnext g:a', 'cnext &l', 'cnext x=y', 'cnext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cnewer ', 'cnewer x', 'cnewer x ', 'cnewer x y', 'cnewer! x', 'cnewer +1 x', 'cnewer $H', '1,3cnewer x', 'cnewer x|e y', 'cnewer x|', 'cnewer g:a', 'cnewer &l', 'cnewer x=y', 'cnewer /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cnfile ', 'cnfile x', 'cnfile x ', 'cnfile x y', 'cnfile! x', 'cnfile +1 x', 'cnfile $H', '1,3cnfile x', 'cnfile x|e y', 'cnfile x|', 'cnfile g:a', 'cnfile &l', 'cnfile x=y', 'cnfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cnoremap ', 'cnoremap x', 'cnoremap x ', 'cnoremap x y', 'cnoremap! x', 'cnoremap +1 x', 'cnoremap $H', '1,3cnoremap x', 'cnoremap x|e y', 'cnoremap x|', 'cnoremap g:a', 'cnoremap &l', 'cnoremap x=y', 'cnoremap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cnoreabbrev ', 'cnoreabbrev x', 'cnoreabbrev x ', 'cnoreabbrev x y', 'cnoreabbrev! x', 'cnoreabbrev +1 x', 'cnoreabbrev $H', '1,3cnoreabbrev x', 'cnoreabbrev x|e y', 'cnoreabbrev x|', 'cnoreabbrev g:a', 'cnoreabbrev &l', 'cnoreabbrev x=y', 'cnoreabbrev /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['copy ', 'copy x', 'copy x ', 'copy x y', 'copy! x', 'copy +1 x', 'copy $H', '1,3copy x', 'copy x|e y', 'copy x|', 'copy g:a', 'copy &l', 'copy x=y', 'copy /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['colder ', 'colder x', 'colder x ', 'colder x y', 'colder! x', 'colder +1 x', 'colder $H', '1,3colder x', 'colder x|e y', 'colder x|', 'colder g:a', 'colder &l', 'colder x=y', 'colder /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['colorscheme ', 'colorscheme x', 'colorscheme x ', 'colorscheme x y', 'colorscheme! x', 'colorscheme +1 x', 'colorscheme $H', '1,3colorscheme x', 'colorscheme x|e y', 'colorscheme x|', 'colorscheme g:a', 'colorscheme &l', 'colorscheme x=y', 'colorscheme /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['command ', 'command x', 'command x ', 'command x y', 'command! x', 'command +1 x', 'command $H', '1,3command x', 'command x|e y', 'command x|', 'command g:a', 'command &l', 'command x=y', 'command /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['comclear ', 'comclear x', 'comclear x ', 'comclear x y', 'comclear! x', 'comclear +1 x', 'comclear $H', '1,3comclear x', 'comclear x|e y', 'comclear x|', 'comclear g:a', 'comclear &l', 'comclear x=y', 'comclear /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['compiler ', 'compiler x', 'compiler x ', 'compiler x y', 'compiler! x', 'compiler +1 x', 'compiler $H', '1,3compiler x', 'compiler x|e y', 'compiler x|', 'compiler g:a', 'compiler &l', 'compiler x=y', 'compiler /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['continue ', 'continue x', 'continue x ', 'continue x y', 'continue! x', 'continue +1 x', 'continue $H', '1,3continue x', 'continue x|e y', 'continue x|', 'continue g:a', 'continue &l', 'continue x=y', 'continue /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['confirm ', 'confirm x', 'confirm x ', 'confirm x y', 'confirm! x', 'confirm +1 x', 'confirm $H', '1,3confirm x', 'confirm x|e y', 'confirm x|', 'confirm g:a', 'confirm &l', 'confirm x=y', 'confirm /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['connect ', 'connect x', 'connect x ', 'connect x y', 'connect! x', 'connect +1 x', 'connect $H', '1,3connect x', 'connect x|e y', 'connect x|', 'connect g:a', 'connect &l', 'connect x=y', 'connect /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['const ', 'const x', 'const x ', 'const x y', 'const! x', 'const +1 x', 'const $H', '1,3const x', 'const x|e y', 'const x|', 'const g:a', 'const &l', 'const x=y', 'const /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['copen ', 'copen x', 'copen x ', 'copen x y', 'copen! x', 'copen +1 x', 'copen $H', '1,3copen x', 'copen x|e y', 'copen x|', 'copen g:a', 'copen &l', 'copen x=y', 'copen /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cprevious ', 'cprevious x', 'cprevious x ', 'cprevious x y', 'cprevious! x', 'cprevious +1 x', 'cprevious $H', '1,3cprevious x', 'cprevious x|e y', 'cprevious x|', 'cprevious g:a', 'cprevious &l', 'cprevious x=y', 'cprevious /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cpfile ', 'cpfile x', 'cpfile x ', 'cpfile x y', 'cpfile! x', 'cpfile +1 x', 'cpfile $H', '1,3cpfile x', 'cpfile x|e y', 'cpfile x|', 'cpfile g:a', 'cpfile &l', 'cpfile x=y', 'cpfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cquit ', 'cquit x', 'cquit x ', 'cquit x y', 'cquit! x', 'cquit +1 x', 'cquit $H', '1,3cquit x', 'cquit x|e y', 'cquit x|', 'cquit g:a', 'cquit &l', 'cquit x=y', 'cquit /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['crewind ', 'crewind x', 'crewind x ', 'crewind x y', 'crewind! x', 'crewind +1 x', 'crewind $H', '1,3crewind x', 'crewind x|e y', 'crewind x|', 'crewind g:a', 'crewind &l', 'crewind x=y', 'crewind /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cunmap ', 'cunmap x', 'cunmap x ', 'cunmap x y', 'cunmap! x', 'cunmap +1 x', 'cunmap $H', '1,3cunmap x', 'cunmap x|e y', 'cunmap x|', 'cunmap g:a', 'cunmap &l', 'cunmap x=y', 'cunmap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cunabbrev ', 'cunabbrev x', 'cunabbrev x ', 'cunabbrev x y', 'cunabbrev! x', 'cunabbrev +1 x', 'cunabbrev $H', '1,3cunabbrev x', 'cunabbrev x|e y', 'cunabbrev x|', 'cunabbrev g:a', 'cunabbrev &l', 'cunabbrev x=y', 'cunabbrev /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['cwindow ', 'cwindow x', 'cwindow x ', 'cwindow x y', 'cwindow! x', 'cwindow +1 x', 'cwindow $H', '1,3cwindow x', 'cwindow x|e y', 'cwindow x|', 'cwindow g:a', 'cwindow &l', 'cwindow x=y', 'cwindow /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['delete ', 'delete x', 'delete x ', 'delete x y', 'delete! x', 'delete +1 x', 'delete $H', '1,3delete x', 'delete x|e y', 'delete x|', 'delete g:a', 'delete &l', 'delete x=y', 'delete /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['delmarks ', 'delmarks x', 'delmarks x ', 'delmarks x y', 'delmarks! x', 'delmarks +1 x', 'delmarks $H', '1,3delmarks x', 'delmarks x|e y', 'delmarks x|', 'delmarks g:a', 'delmarks &l', 'delmarks x=y', 'delmarks /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['debug ', 'debug x', 'debug x ', 'debug x y', 'debug! x', 'debug +1 x', 'debug $H', '1,3debug x', 'debug x|e y', 'debug x|', 'debug g:a', 'debug &l', 'debug x=y', 'debug /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['debuggreedy ', 'debuggreedy x', 'debuggreedy x ', 'debuggreedy x y', 'debuggreedy! x', 'debuggreedy +1 x', 'debuggreedy $H', '1,3debuggreedy x', 'debuggreedy x|e y', 'debuggreedy x|', 'debuggreedy g:a', 'debuggreedy &l', 'debuggreedy x=y', 'debuggreedy /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['defer ', 'defer x', 'defer x ', 'defer x y', 'defer! x', 'defer +1 x', 'defer $H', '1,3defer x', 'defer x|e y', 'defer x|', 'defer g:a', 'defer &l', 'defer x=y', 'defer /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['delcommand ', 'delcommand x', 'delcommand x ', 'delcommand x y', 'delcommand! x', 'delcommand +1 x', 'delcommand $H', '1,3delcommand x', 'delcommand x|e y', 'delcommand x|', 'delcommand g:a', 'delcommand &l', 'delcommand x=y', 'delcommand /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['delfunction ', 'delfunction x', 'delfunction x ', 'delfunction x y', 'delfunction! x', 'delfunction +1 x', 'delfunction $H', '1,3delfunction x', 'delfunction x|e y', 'delfunction x|', 'delfunction g:a', 'delfunction &l', 'delfunction x=y', 'delfunction /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['detach ', 'detach x', 'detach x ', 'detach x y', 'detach! x', 'detach +1 x', 'detach $H', '1,3detach x', 'detach x|e y', 'detach x|', 'detach g:a', 'detach &l', 'detach x=y', 'detach /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['display ', 'display x', 'display x ', 'display x y', 'display! x', 'display +1 x', 'display $H', '1,3display x', 'display x|e y', 'display x|', 'display g:a', 'display &l', 'display x=y', 'display /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['diffupdate ', 'diffupdate x', 'diffupdate x ', 'diffupdate x y', 'diffupdate! x', 'diffupdate +1 x', 'diffupdate $H', '1,3diffupdate x', 'diffupdate x|e y', 'diffupdate x|', 'diffupdate g:a', 'diffupdate &l', 'diffupdate x=y', 'diffupdate /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['diffget ', 'diffget x', 'diffget x ', 'diffget x y', 'diffget! x', 'diffget +1 x', 'diffget $H', '1,3diffget x', 'diffget x|e y', 'diffget x|', 'diffget g:a', 'diffget &l', 'diffget x=y', 'diffget /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['diffoff ', 'diffoff x', 'diffoff x ', 'diffoff x y', 'diffoff! x', 'diffoff +1 x', 'diffoff $H', '1,3diffoff x', 'diffoff x|e y', 'diffoff x|', 'diffoff g:a', 'diffoff &l', 'diffoff x=y', 'diffoff /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['diffpatch ', 'diffpatch x', 'diffpatch x ', 'diffpatch x y', 'diffpatch! x', 'diffpatch +1 x', 'diffpatch $H', '1,3diffpatch x', 'diffpatch x|e y', 'diffpatch x|', 'diffpatch g:a', 'diffpatch &l', 'diffpatch x=y', 'diffpatch /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['diffput ', 'diffput x', 'diffput x ', 'diffput x y', 'diffput! x', 'diffput +1 x', 'diffput $H', '1,3diffput x', 'diffput x|e y', 'diffput x|', 'diffput g:a', 'diffput &l', 'diffput x=y', 'diffput /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['diffsplit ', 'diffsplit x', 'diffsplit x ', 'diffsplit x y', 'diffsplit! x', 'diffsplit +1 x', 'diffsplit $H', '1,3diffsplit x', 'diffsplit x|e y', 'diffsplit x|', 'diffsplit g:a', 'diffsplit &l', 'diffsplit x=y', 'diffsplit /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['diffthis ', 'diffthis x', 'diffthis x ', 'diffthis x y', 'diffthis! x', 'diffthis +1 x', 'diffthis $H', '1,3diffthis x', 'diffthis x|e y', 'diffthis x|', 'diffthis g:a', 'diffthis &l', 'diffthis x=y', 'diffthis /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['digraphs ', 'digraphs x', 'digraphs x ', 'digraphs x y', 'digraphs! x', 'digraphs +1 x', 'digraphs $H', '1,3digraphs x', 'digraphs x|e y', 'digraphs x|', 'digraphs g:a', 'digraphs &l', 'digraphs x=y', 'digraphs /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['djump ', 'djump x', 'djump x ', 'djump x y', 'djump! x', 'djump +1 x', 'djump $H', '1,3djump x', 'djump x|e y', 'djump x|', 'djump g:a', 'djump &l', 'djump x=y', 'djump /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['dlist ', 'dlist x', 'dlist x ', 'dlist x y', 'dlist! x', 'dlist +1 x', 'dlist $H', '1,3dlist x', 'dlist x|e y', 'dlist x|', 'dlist g:a', 'dlist &l', 'dlist x=y', 'dlist /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['doautocmd ', 'doautocmd x', 'doautocmd x ', 'doautocmd x y', 'doautocmd! x', 'doautocmd +1 x', 'doautocmd $H', '1,3doautocmd x', 'doautocmd x|e y', 'doautocmd x|', 'doautocmd g:a', 'doautocmd &l', 'doautocmd x=y', 'doautocmd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['doautoall ', 'doautoall x', 'doautoall x ', 'doautoall x y', 'doautoall! x', 'doautoall +1 x', 'doautoall $H', '1,3doautoall x', 'doautoall x|e y', 'doautoall x|', 'doautoall g:a', 'doautoall &l', 'doautoall x=y', 'doautoall /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['drop ', 'drop x', 'drop x ', 'drop x y', 'drop! x', 'drop +1 x', 'drop $H', '1,3drop x', 'drop x|e y', 'drop x|', 'drop g:a', 'drop &l', 'drop x=y', 'drop /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['dsearch ', 'dsearch x', 'dsearch x ', 'dsearch x y', 'dsearch! x', 'dsearch +1 x', 'dsearch $H', '1,3dsearch x', 'dsearch x|e y', 'dsearch x|', 'dsearch g:a', 'dsearch &l', 'dsearch x=y', 'dsearch /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['dsplit ', 'dsplit x', 'dsplit x ', 'dsplit x y', 'dsplit! x', 'dsplit +1 x', 'dsplit $H', '1,3dsplit x', 'dsplit x|e y', 'dsplit x|', 'dsplit g:a', 'dsplit &l', 'dsplit x=y', 'dsplit /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['edit ', 'edit x', 'edit x ', 'edit x y', 'edit! x', 'edit +1 x', 'edit $H', '1,3edit x', 'edit x|e y', 'edit x|', 'edit g:a', 'edit &l', 'edit x=y', 'edit /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['earlier ', 'earlier x', 'earlier x ', 'earlier x y', 'earlier! x', 'earlier +1 x', 'earlier $H', '1,3earlier x', 'earlier x|e y', 'earlier x|', 'earlier g:a', 'earlier &l', 'earlier x=y', 'earlier /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['echo ', 'echo x', 'echo x ', 'echo x y', 'echo! x', 'echo +1 x', 'echo $H', '1,3echo x', 'echo x|e y', 'echo x|', 'echo g:a', 'echo &l', 'echo x=y', 'echo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['echoerr ', 'echoerr x', 'echoerr x ', 'echoerr x y', 'echoerr! x', 'echoerr +1 x', 'echoerr $H', '1,3echoerr x', 'echoerr x|e y', 'echoerr x|', 'echoerr g:a', 'echoerr &l', 'echoerr x=y', 'echoerr /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['echohl ', 'echohl x', 'echohl x ', 'echohl x y', 'echohl! x', 'echohl +1 x', 'echohl $H', '1,3echohl x', 'echohl x|e y', 'echohl x|', 'echohl g:a', 'echohl &l', 'echohl x=y', 'echohl /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['echomsg ', 'echomsg x', 'echomsg x ', 'echomsg x y', 'echomsg! x', 'echomsg +1 x', 'echomsg $H', '1,3echomsg x', 'echomsg x|e y', 'echomsg x|', 'echomsg g:a', 'echomsg &l', 'echomsg x=y', 'echomsg /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['echon ', 'echon x', 'echon x ', 'echon x y', 'echon! x', 'echon +1 x', 'echon $H', '1,3echon x', 'echon x|e y', 'echon x|', 'echon g:a', 'echon &l', 'echon x=y', 'echon /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['else ', 'else x', 'else x ', 'else x y', 'else! x', 'else +1 x', 'else $H', '1,3else x', 'else x|e y', 'else x|', 'else g:a', 'else &l', 'else x=y', 'else /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['elseif ', 'elseif x', 'elseif x ', 'elseif x y', 'elseif! x', 'elseif +1 x', 'elseif $H', '1,3elseif x', 'elseif x|e y', 'elseif x|', 'elseif g:a', 'elseif &l', 'elseif x=y', 'elseif /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['endif ', 'endif x', 'endif x ', 'endif x y', 'endif! x', 'endif +1 x', 'endif $H', '1,3endif x', 'endif x|e y', 'endif x|', 'endif g:a', 'endif &l', 'endif x=y', 'endif /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['endfunction ', 'endfunction x', 'endfunction x ', 'endfunction x y', 'endfunction! x', 'endfunction +1 x', 'endfunction $H', '1,3endfunction x', 'endfunction x|e y', 'endfunction x|', 'endfunction g:a', 'endfunction &l', 'endfunction x=y', 'endfunction /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['endfor ', 'endfor x', 'endfor x ', 'endfor x y', 'endfor! x', 'endfor +1 x', 'endfor $H', '1,3endfor x', 'endfor x|e y', 'endfor x|', 'endfor g:a', 'endfor &l', 'endfor x=y', 'endfor /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['endtry ', 'endtry x', 'endtry x ', 'endtry x y', 'endtry! x', 'endtry +1 x', 'endtry $H', '1,3endtry x', 'endtry x|e y', 'endtry x|', 'endtry g:a', 'endtry &l', 'endtry x=y', 'endtry /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['endwhile ', 'endwhile x', 'endwhile x ', 'endwhile x y', 'endwhile! x', 'endwhile +1 x', 'endwhile $H', '1,3endwhile x', 'endwhile x|e y', 'endwhile x|', 'endwhile g:a', 'endwhile &l', 'endwhile x=y', 'endwhile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['enew ', 'enew x', 'enew x ', 'enew x y', 'enew! x', 'enew +1 x', 'enew $H', '1,3enew x', 'enew x|e y', 'enew x|', 'enew g:a', 'enew &l', 'enew x=y', 'enew /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['eval ', 'eval x', 'eval x ', 'eval x y', 'eval! x', 'eval +1 x', 'eval $H', '1,3eval x', 'eval x|e y', 'eval x|', 'eval g:a', 'eval &l', 'eval x=y', 'eval /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ex ', 'ex x', 'ex x ', 'ex x y', 'ex! x', 'ex +1 x', 'ex $H', '1,3ex x', 'ex x|e y', 'ex x|', 'ex g:a', 'ex &l', 'ex x=y', 'ex /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['execute ', 'execute x', 'execute x ', 'execute x y', 'execute! x', 'execute +1 x', 'execute $H', '1,3execute x', 'execute x|e y', 'execute x|', 'execute g:a', 'execute &l', 'execute x=y', 'execute /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['exit ', 'exit x', 'exit x ', 'exit x y', 'exit! x', 'exit +1 x', 'exit $H', '1,3exit x', 'exit x|e y', 'exit x|', 'exit g:a', 'exit &l', 'exit x=y', 'exit /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['exmode ', 'exmode x', 'exmode x ', 'exmode x y', 'exmode! x', 'exmode +1 x', 'exmode $H', '1,3exmode x', 'exmode x|e y', 'exmode x|', 'exmode g:a', 'exmode &l', 'exmode x=y', 'exmode /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['exusage ', 'exusage x', 'exusage x ', 'exusage x y', 'exusage! x', 'exusage +1 x', 'exusage $H', '1,3exusage x', 'exusage x|e y', 'exusage x|', 'exusage g:a', 'exusage &l', 'exusage x=y', 'exusage /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['file ', 'file x', 'file x ', 'file x y', 'file! x', 'file +1 x', 'file $H', '1,3file x', 'file x|e y', 'file x|', 'file g:a', 'file &l', 'file x=y', 'file /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['files ', 'files x', 'files x ', 'files x y', 'files! x', 'files +1 x', 'files $H', '1,3files x', 'files x|e y', 'files x|', 'files g:a', 'files &l', 'files x=y', 'files /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['filetype ', 'filetype x', 'filetype x ', 'filetype x y', 'filetype! x', 'filetype +1 x', 'filetype $H', '1,3filetype x', 'filetype x|e y', 'filetype x|', 'filetype g:a', 'filetype &l', 'filetype x=y', 'filetype /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['filter ', 'filter x', 'filter x ', 'filter x y', 'filter! x', 'filter +1 x', 'filter $H', '1,3filter x', 'filter x|e y', 'filter x|', 'filter g:a', 'filter &l', 'filter x=y', 'filter /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['find ', 'find x', 'find x ', 'find x y', 'find! x', 'find +1 x', 'find $H', '1,3find x', 'find x|e y', 'find x|', 'find g:a', 'find &l', 'find x=y', 'find /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['finally ', 'finally x', 'finally x ', 'finally x y', 'finally! x', 'finally +1 x', 'finally $H', '1,3finally x', 'finally x|e y', 'finally x|', 'finally g:a', 'finally &l', 'finally x=y', 'finally /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['finish ', 'finish x', 'finish x ', 'finish x y', 'finish! x', 'finish +1 x', 'finish $H', '1,3finish x', 'finish x|e y', 'finish x|', 'finish g:a', 'finish &l', 'finish x=y', 'finish /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['first ', 'first x', 'first x ', 'first x y', 'first! x', 'first +1 x', 'first $H', '1,3first x', 'first x|e y', 'first x|', 'first g:a', 'first &l', 'first x=y', 'first /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['fold ', 'fold x', 'fold x ', 'fold x y', 'fold! x', 'fold +1 x', 'fold $H', '1,3fold x', 'fold x|e y', 'fold x|', 'fold g:a', 'fold &l', 'fold x=y', 'fold /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['foldclose ', 'foldclose x', 'foldclose x ', 'foldclose x y', 'foldclose! x', 'foldclose +1 x', 'foldclose $H', '1,3foldclose x', 'foldclose x|e y', 'foldclose x|', 'foldclose g:a', 'foldclose &l', 'foldclose x=y', 'foldclose /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['folddoopen ', 'folddoopen x', 'folddoopen x ', 'folddoopen x y', 'folddoopen! x', 'folddoopen +1 x', 'folddoopen $H', '1,3folddoopen x', 'folddoopen x|e y', 'folddoopen x|', 'folddoopen g:a', 'folddoopen &l', 'folddoopen x=y', 'folddoopen /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['folddoclosed ', 'folddoclosed x', 'folddoclosed x ', 'folddoclosed x y', 'folddoclosed! x', 'folddoclosed +1 x', 'folddoclosed $H', '1,3folddoclosed x', 'folddoclosed x|e y', 'folddoclosed x|', 'folddoclosed g:a', 'folddoclosed &l', 'folddoclosed x=y', 'folddoclosed /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['foldopen ', 'foldopen x', 'foldopen x ', 'foldopen x y', 'foldopen! x', 'foldopen +1 x', 'foldopen $H', '1,3foldopen x', 'foldopen x|e y', 'foldopen x|', 'foldopen g:a', 'foldopen &l', 'foldopen x=y', 'foldopen /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['for ', 'for x', 'for x ', 'for x y', 'for! x', 'for +1 x', 'for $H', '1,3for x', 'for x|e y', 'for x|', 'for g:a', 'for &l', 'for x=y', 'for /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['function ', 'function x', 'function x ', 'function x y', 'function! x', 'function +1 x', 'function $H', '1,3function x', 'function x|e y', 'function x|', 'function g:a', 'function &l', 'function x=y', 'function /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['fclose ', 'fclose x', 'fclose x ', 'fclose x y', 'fclose! x', 'fclose +1 x', 'fclose $H', '1,3fclose x', 'fclose x|e y', 'fclose x|', 'fclose g:a', 'fclose &l', 'fclose x=y', 'fclose /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['global ', 'global x', 'global x ', 'global x y', 'global! x', 'global +1 x', 'global $H', '1,3global x', 'global x|e y', 'global x|', 'global g:a', 'global &l', 'global x=y', 'global /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['goto ', 'goto x', 'goto x ', 'goto x y', 'goto! x', 'goto +1 x', 'goto $H', '1,3goto x', 'goto x|e y', 'goto x|', 'goto g:a', 'goto &l', 'goto x=y', 'goto /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['grep ', 'grep x', 'grep x ', 'grep x y', 'grep! x', 'grep +1 x', 'grep $H', '1,3grep x', 'grep x|e y', 'grep x|', 'grep g:a', 'grep &l', 'grep x=y', 'grep /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['grepadd ', 'grepadd x', 'grepadd x ', 'grepadd x y', 'grepadd! x', 'grepadd +1 x', 'grepadd $H', '1,3grepadd x', 'grepadd x|e y', 'grepadd x|', 'grepadd g:a', 'grepadd &l', 'grepadd x=y', 'grepadd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['gui ', 'gui x', 'gui x ', 'gui x y', 'gui! x', 'gui +1 x', 'gui $H', '1,3gui x', 'gui x|e y', 'gui x|', 'gui g:a', 'gui &l', 'gui x=y', 'gui /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['gvim ', 'gvim x', 'gvim x ', 'gvim x y', 'gvim! x', 'gvim +1 x', 'gvim $H', '1,3gvim x', 'gvim x|e y', 'gvim x|', 'gvim g:a', 'gvim &l', 'gvim x=y', 'gvim /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['help ', 'help x', 'help x ', 'help x y', 'help! x', 'help +1 x', 'help $H', '1,3help x', 'help x|e y', 'help x|', 'help g:a', 'help &l', 'help x=y', 'help /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['helpclose ', 'helpclose x', 'helpclose x ', 'helpclose x y', 'helpclose! x', 'helpclose +1 x', 'helpclose $H', '1,3helpclose x', 'helpclose x|e y', 'helpclose x|', 'helpclose g:a', 'helpclose &l', 'helpclose x=y', 'helpclose /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['helpgrep ', 'helpgrep x', 'helpgrep x ', 'helpgrep x y', 'helpgrep! x', 'helpgrep +1 x', 'helpgrep $H', '1,3helpgrep x', 'helpgrep x|e y', 'helpgrep x|', 'helpgrep g:a', 'helpgrep &l', 'helpgrep x=y', 'helpgrep /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['helptags ', 'helptags x', 'helptags x ', 'helptags x y', 'helptags! x', 'helptags +1 x', 'helptags $H', '1,3helptags x', 'helptags x|e y', 'helptags x|', 'helptags g:a', 'helptags &l', 'helptags x=y', 'helptags /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['highlight ', 'highlight x', 'highlight x ', 'highlight x y', 'highlight! x', 'highlight +1 x', 'highlight $H', '1,3highlight x', 'highlight x|e y', 'highlight x|', 'highlight g:a', 'highlight &l', 'highlight x=y', 'highlight /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['hide ', 'hide x', 'hide x ', 'hide x y', 'hide! x', 'hide +1 x', 'hide $H', '1,3hide x', 'hide x|e y', 'hide x|', 'hide g:a', 'hide &l', 'hide x=y', 'hide /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['history ', 'history x', 'history x ', 'history x y', 'history! x', 'history +1 x', 'history $H', '1,3history x', 'history x|e y', 'history x|', 'history g:a', 'history &l', 'history x=y', 'history /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['horizontal ', 'horizontal x', 'horizontal x ', 'horizontal x y', 'horizontal! x', 'horizontal +1 x', 'horizontal $H', '1,3horizontal x', 'horizontal x|e y', 'horizontal x|', 'horizontal g:a', 'horizontal &l', 'horizontal x=y', 'horizontal /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['insert ', 'insert x', 'insert x ', 'insert x y', 'insert! x', 'insert +1 x', 'insert $H', '1,3insert x', 'insert x|e y', 'insert x|', 'insert g:a', 'insert &l', 'insert x=y', 'insert /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['iabbrev ', 'iabbrev x', 'iabbrev x ', 'iabbrev x y', 'iabbrev! x', 'iabbrev +1 x', 'iabbrev $H', '1,3iabbrev x', 'iabbrev x|e y', 'iabbrev x|', 'iabbrev g:a', 'iabbrev &l', 'iabbrev x=y', 'iabbrev /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['iabclear ', 'iabclear x', 'iabclear x ', 'iabclear x y', 'iabclear! x', 'iabclear +1 x', 'iabclear $H', '1,3iabclear x', 'iabclear x|e y', 'iabclear x|', 'iabclear g:a', 'iabclear &l', 'iabclear x=y', 'iabclear /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['if ', 'if x', 'if x ', 'if x y', 'if! x', 'if +1 x', 'if $H', '1,3if x', 'if x|e y', 'if x|', 'if g:a', 'if &l', 'if x=y', 'if /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ijump ', 'ijump x', 'ijump x ', 'ijump x y', 'ijump! x', 'ijump +1 x', 'ijump $H', '1,3ijump x', 'ijump x|e y', 'ijump x|', 'ijump g:a', 'ijump &l', 'ijump x=y', 'ijump /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ilist ', 'ilist x', 'ilist x ', 'ilist x y', 'ilist! x', 'ilist +1 x', 'ilist $H', '1,3ilist x', 'ilist x|e y', 'ilist x|', 'ilist g:a', 'ilist &l', 'ilist x=y', 'ilist /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['imap ', 'imap x', 'imap x ', 'imap x y', 'imap! x', 'imap +1 x', 'imap $H', '1,3imap x', 'imap x|e y', 'imap x|', 'imap g:a', 'imap &l', 'imap x=y', 'imap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['imapclear ', 'imapclear x', 'imapclear x ', 'imapclear x y', 'imapclear! x', 'imapclear +1 x', 'imapclear $H', '1,3imapclear x', 'imapclear x|e y', 'imapclear x|', 'imapclear g:a', 'imapclear &l', 'imapclear x=y', 'imapclear /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['inoremap ', 'inoremap x', 'inoremap x ', 'inoremap x y', 'inoremap! x', 'inoremap +1 x', 'inoremap $H', '1,3inoremap x', 'inoremap x|e y', 'inoremap x|', 'inoremap g:a', 'inoremap &l', 'inoremap x=y', 'inoremap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['inoreabbrev ', 'inoreabbrev x', 'inoreabbrev x ', 'inoreabbrev x y', 'inoreabbrev! x', 'inoreabbrev +1 x', 'inoreabbrev $H', '1,3inoreabbrev x', 'inoreabbrev x|e y', 'inoreabbrev x|', 'inoreabbrev g:a', 'inoreabbrev &l', 'inoreabbrev x=y', 'inoreabbrev /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['intro ', 'intro x', 'intro x ', 'intro x y', 'intro! x', 'intro +1 x', 'intro $H', '1,3intro x', 'intro x|e y', 'intro x|', 'intro g:a', 'intro &l', 'intro x=y', 'intro /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['iput ', 'iput x', 'iput x ', 'iput x y', 'iput! x', 'iput +1 x', 'iput $H', '1,3iput x', 'iput x|e y', 'iput x|', 'iput g:a', 'iput &l', 'iput x=y', 'iput /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['isearch ', 'isearch x', 'isearch x ', 'isearch x y', 'isearch! x', 'isearch +1 x', 'isearch $H', '1,3isearch x', 'isearch x|e y', 'isearch x|', 'isearch g:a', 'isearch &l', 'isearch x=y', 'isearch /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['isplit ', 'isplit x', 'isplit x ', 'isplit x y', 'isplit! x', 'isplit +1 x', 'isplit $H', '1,3isplit x', 'isplit x|e y', 'isplit x|', 'isplit g:a', 'isplit &l', 'isplit x=y', 'isplit /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['iunmap ', 'iunmap x', 'iunmap x ', 'iunmap x y', 'iunmap! x', 'iunmap +1 x', 'iunmap $H', '1,3iunmap x', 'iunmap x|e y', 'iunmap x|', 'iunmap g:a', 'iunmap &l', 'iunmap x=y', 'iunmap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['iunabbrev ', 'iunabbrev x', 'iunabbrev x ', 'iunabbrev x y', 'iunabbrev! x', 'iunabbrev +1 x', 'iunabbrev $H', '1,3iunabbrev x', 'iunabbrev x|e y', 'iunabbrev x|', 'iunabbrev g:a', 'iunabbrev &l', 'iunabbrev x=y', 'iunabbrev /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['join ', 'join x', 'join x ', 'join x y', 'join! x', 'join +1 x', 'join $H', '1,3join x', 'join x|e y', 'join x|', 'join g:a', 'join &l', 'join x=y', 'join /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['jumps ', 'jumps x', 'jumps x ', 'jumps x y', 'jumps! x', 'jumps +1 x', 'jumps $H', '1,3jumps x', 'jumps x|e y', 'jumps x|', 'jumps g:a', 'jumps &l', 'jumps x=y', 'jumps /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['k ', 'k x', 'k x ', 'k x y', 'k! x', 'k +1 x', 'k $H', '1,3k x', 'k x|e y', 'k x|', 'k g:a', 'k &l', 'k x=y', 'k /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['keepmarks ', 'keepmarks x', 'keepmarks x ', 'keepmarks x y', 'keepmarks! x', 'keepmarks +1 x', 'keepmarks $H', '1,3keepmarks x', 'keepmarks x|e y', 'keepmarks x|', 'keepmarks g:a', 'keepmarks &l', 'keepmarks x=y', 'keepmarks /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['keepjumps ', 'keepjumps x', 'keepjumps x ', 'keepjumps x y', 'keepjumps! x', 'keepjumps +1 x', 'keepjumps $H', '1,3keepjumps x', 'keepjumps x|e y', 'keepjumps x|', 'keepjumps g:a', 'keepjumps &l', 'keepjumps x=y', 'keepjumps /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['keeppatterns ', 'keeppatterns x', 'keeppatterns x ', 'keeppatterns x y', 'keeppatterns! x', 'keeppatterns +1 x', 'keeppatterns $H', '1,3keeppatterns x', 'keeppatterns x|e y', 'keeppatterns x|', 'keeppatterns g:a', 'keeppatterns &l', 'keeppatterns x=y', 'keeppatterns /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['keepalt ', 'keepalt x', 'keepalt x ', 'keepalt x y', 'keepalt! x', 'keepalt +1 x', 'keepalt $H', '1,3keepalt x', 'keepalt x|e y', 'keepalt x|', 'keepalt g:a', 'keepalt &l', 'keepalt x=y', 'keepalt /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['list ', 'list x', 'list x ', 'list x y', 'list! x', 'list +1 x', 'list $H', '1,3list x', 'list x|e y', 'list x|', 'list g:a', 'list &l', 'list x=y', 'list /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lNext ', 'lNext x', 'lNext x ', 'lNext x y', 'lNext! x', 'lNext +1 x', 'lNext $H', '1,3lNext x', 'lNext x|e y', 'lNext x|', 'lNext g:a', 'lNext &l', 'lNext x=y', 'lNext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lNfile ', 'lNfile x', 'lNfile x ', 'lNfile x y', 'lNfile! x', 'lNfile +1 x', 'lNfile $H', '1,3lNfile x', 'lNfile x|e y', 'lNfile x|', 'lNfile g:a', 'lNfile &l', 'lNfile x=y', 'lNfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['last ', 'last x', 'last x ', 'last x y', 'last! x', 'last +1 x', 'last $H', '1,3last x', 'last x|e y', 'last x|', 'last g:a', 'last &l', 'last x=y', 'last /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['labove ', 'labove x', 'labove x ', 'labove x y', 'labove! x', 'labove +1 x', 'labove $H', '1,3labove x', 'labove x|e y', 'labove x|', 'labove g:a', 'labove &l', 'labove x=y', 'labove /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['language ', 'language x', 'language x ', 'language x y', 'language! x', 'language +1 x', 'language $H', '1,3language x', 'language x|e y', 'language x|', 'language g:a', 'language &l', 'language x=y', 'language /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['laddexpr ', 'laddexpr x', 'laddexpr x ', 'laddexpr x y', 'laddexpr! x', 'laddexpr +1 x', 'laddexpr $H', '1,3laddexpr x', 'laddexpr x|e y', 'laddexpr x|', 'laddexpr g:a', 'laddexpr &l', 'laddexpr x=y', 'laddexpr /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['laddbuffer ', 'laddbuffer x', 'laddbuffer x ', 'laddbuffer x y', 'laddbuffer! x', 'laddbuffer +1 x', 'laddbuffer $H', '1,3laddbuffer x', 'laddbuffer x|e y', 'laddbuffer x|', 'laddbuffer g:a', 'laddbuffer &l', 'laddbuffer x=y', 'laddbuffer /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['laddfile ', 'laddfile x', 'laddfile x ', 'laddfile x y', 'laddfile! x', 'laddfile +1 x', 'laddfile $H', '1,3laddfile x', 'laddfile x|e y', 'laddfile x|', 'laddfile g:a', 'laddfile &l', 'laddfile x=y', 'laddfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lafter ', 'lafter x', 'lafter x ', 'lafter x y', 'lafter! x', 'lafter +1 x', 'lafter $H', '1,3lafter x', 'lafter x|e y', 'lafter x|', 'lafter g:a', 'lafter &l', 'lafter x=y', 'lafter /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['later ', 'later x', 'later x ', 'later x y', 'later! x', 'later +1 x', 'later $H', '1,3later x', 'later x|e y', 'later x|', 'later g:a', 'later &l', 'later x=y', 'later /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lbuffer ', 'lbuffer x', 'lbuffer x ', 'lbuffer x y', 'lbuffer! x', 'lbuffer +1 x', 'lbuffer $H', '1,3lbuffer x', 'lbuffer x|e y', 'lbuffer x|', 'lbuffer g:a', 'lbuffer &l', 'lbuffer x=y', 'lbuffer /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lbefore ', 'lbefore x', 'lbefore x ', 'lbefore x y', 'lbefore! x', 'lbefore +1 x', 'lbefore $H', '1,3lbefore x', 'lbefore x|e y', 'lbefore x|', 'lbefore g:a', 'lbefore &l', 'lbefore x=y', 'lbefore /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lbelow ', 'lbelow x', 'lbelow x ', 'lbelow x y', 'lbelow! x', 'lbelow +1 x', 'lbelow $H', '1,3lbelow x', 'lbelow x|e y', 'lbelow x|', 'lbelow g:a', 'lbelow &l', 'lbelow x=y', 'lbelow /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lbottom ', 'lbottom x', 'lbottom x ', 'lbottom x y', 'lbottom! x', 'lbottom +1 x', 'lbottom $H', '1,3lbottom x', 'lbottom x|e y', 'lbottom x|', 'lbottom g:a', 'lbottom &l', 'lbottom x=y', 'lbottom /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lcd ', 'lcd x', 'lcd x ', 'lcd x y', 'lcd! x', 'lcd +1 x', 'lcd $H', '1,3lcd x', 'lcd x|e y', 'lcd x|', 'lcd g:a', 'lcd &l', 'lcd x=y', 'lcd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lchdir ', 'lchdir x', 'lchdir x ', 'lchdir x y', 'lchdir! x', 'lchdir +1 x', 'lchdir $H', '1,3lchdir x', 'lchdir x|e y', 'lchdir x|', 'lchdir g:a', 'lchdir &l', 'lchdir x=y', 'lchdir /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lclose ', 'lclose x', 'lclose x ', 'lclose x y', 'lclose! x', 'lclose +1 x', 'lclose $H', '1,3lclose x', 'lclose x|e y', 'lclose x|', 'lclose g:a', 'lclose &l', 'lclose x=y', 'lclose /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ldo ', 'ldo x', 'ldo x ', 'ldo x y', 'ldo! x', 'ldo +1 x', 'ldo $H', '1,3ldo x', 'ldo x|e y', 'ldo x|', 'ldo g:a', 'ldo &l', 'ldo x=y', 'ldo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['left ', 'left x', 'left x ', 'left x y', 'left! x', 'left +1 x', 'left $H', '1,3left x', 'left x|e y', 'left x|', 'left g:a', 'left &l', 'left x=y', 'left /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['leftabove ', 'leftabove x', 'leftabove x ', 'leftabove x y', 'leftabove! x', 'leftabove +1 x', 'leftabove $H', '1,3leftabove x', 'leftabove x|e y', 'leftabove x|', 'leftabove g:a', 'leftabove &l', 'leftabove x=y', 'leftabove /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['let ', 'let x', 'let x ', 'let x y', 'let! x', 'let +1 x', 'let $H', '1,3let x', 'let x|e y', 'let x|', 'let g:a', 'let &l', 'let x=y', 'let /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lexpr ', 'lexpr x', 'lexpr x ', 'lexpr x y', 'lexpr! x', 'lexpr +1 x', 'lexpr $H', '1,3lexpr x', 'lexpr x|e y', 'lexpr x|', 'lexpr g:a', 'lexpr &l', 'lexpr x=y', 'lexpr /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lfile ', 'lfile x', 'lfile x ', 'lfile x y', 'lfile! x', 'lfile +1 x', 'lfile $H', '1,3lfile x', 'lfile x|e y', 'lfile x|', 'lfile g:a', 'lfile &l', 'lfile x=y', 'lfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lfdo ', 'lfdo x', 'lfdo x ', 'lfdo x y', 'lfdo! x', 'lfdo +1 x', 'lfdo $H', '1,3lfdo x', 'lfdo x|e y', 'lfdo x|', 'lfdo g:a', 'lfdo &l', 'lfdo x=y', 'lfdo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lfirst ', 'lfirst x', 'lfirst x ', 'lfirst x y', 'lfirst! x', 'lfirst +1 x', 'lfirst $H', '1,3lfirst x', 'lfirst x|e y', 'lfirst x|', 'lfirst g:a', 'lfirst &l', 'lfirst x=y', 'lfirst /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lgetfile ', 'lgetfile x', 'lgetfile x ', 'lgetfile x y', 'lgetfile! x', 'lgetfile +1 x', 'lgetfile $H', '1,3lgetfile x', 'lgetfile x|e y', 'lgetfile x|', 'lgetfile g:a', 'lgetfile &l', 'lgetfile x=y', 'lgetfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lgetbuffer ', 'lgetbuffer x', 'lgetbuffer x ', 'lgetbuffer x y', 'lgetbuffer! x', 'lgetbuffer +1 x', 'lgetbuffer $H', '1,3lgetbuffer x', 'lgetbuffer x|e y', 'lgetbuffer x|', 'lgetbuffer g:a', 'lgetbuffer &l', 'lgetbuffer x=y', 'lgetbuffer /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lgetexpr ', 'lgetexpr x', 'lgetexpr x ', 'lgetexpr x y', 'lgetexpr! x', 'lgetexpr +1 x', 'lgetexpr $H', '1,3lgetexpr x', 'lgetexpr x|e y', 'lgetexpr x|', 'lgetexpr g:a', 'lgetexpr &l', 'lgetexpr x=y', 'lgetexpr /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lgrep ', 'lgrep x', 'lgrep x ', 'lgrep x y', 'lgrep! x', 'lgrep +1 x', 'lgrep $H', '1,3lgrep x', 'lgrep x|e y', 'lgrep x|', 'lgrep g:a', 'lgrep &l', 'lgrep x=y', 'lgrep /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lgrepadd ', 'lgrepadd x', 'lgrepadd x ', 'lgrepadd x y', 'lgrepadd! x', 'lgrepadd +1 x', 'lgrepadd $H', '1,3lgrepadd x', 'lgrepadd x|e y', 'lgrepadd x|', 'lgrepadd g:a', 'lgrepadd &l', 'lgrepadd x=y', 'lgrepadd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lhelpgrep ', 'lhelpgrep x', 'lhelpgrep x ', 'lhelpgrep x y', 'lhelpgrep! x', 'lhelpgrep +1 x', 'lhelpgrep $H', '1,3lhelpgrep x', 'lhelpgrep x|e y', 'lhelpgrep x|', 'lhelpgrep g:a', 'lhelpgrep &l', 'lhelpgrep x=y', 'lhelpgrep /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lhistory ', 'lhistory x', 'lhistory x ', 'lhistory x y', 'lhistory! x', 'lhistory +1 x', 'lhistory $H', '1,3lhistory x', 'lhistory x|e y', 'lhistory x|', 'lhistory g:a', 'lhistory &l', 'lhistory x=y', 'lhistory /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ll ', 'll x', 'll x ', 'll x y', 'll! x', 'll +1 x', 'll $H', '1,3ll x', 'll x|e y', 'll x|', 'll g:a', 'll &l', 'll x=y', 'll /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['llast ', 'llast x', 'llast x ', 'llast x y', 'llast! x', 'llast +1 x', 'llast $H', '1,3llast x', 'llast x|e y', 'llast x|', 'llast g:a', 'llast &l', 'llast x=y', 'llast /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['llist ', 'llist x', 'llist x ', 'llist x y', 'llist! x', 'llist +1 x', 'llist $H', '1,3llist x', 'llist x|e y', 'llist x|', 'llist g:a', 'llist &l', 'llist x=y', 'llist /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lmap ', 'lmap x', 'lmap x ', 'lmap x y', 'lmap! x', 'lmap +1 x', 'lmap $H', '1,3lmap x', 'lmap x|e y', 'lmap x|', 'lmap g:a', 'lmap &l', 'lmap x=y', 'lmap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lmapclear ', 'lmapclear x', 'lmapclear x ', 'lmapclear x y', 'lmapclear! x', 'lmapclear +1 x', 'lmapclear $H', '1,3lmapclear x', 'lmapclear x|e y', 'lmapclear x|', 'lmapclear g:a', 'lmapclear &l', 'lmapclear x=y', 'lmapclear /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lmake ', 'lmake x', 'lmake x ', 'lmake x y', 'lmake! x', 'lmake +1 x', 'lmake $H', '1,3lmake x', 'lmake x|e y', 'lmake x|', 'lmake g:a', 'lmake &l', 'lmake x=y', 'lmake /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lnoremap ', 'lnoremap x', 'lnoremap x ', 'lnoremap x y', 'lnoremap! x', 'lnoremap +1 x', 'lnoremap $H', '1,3lnoremap x', 'lnoremap x|e y', 'lnoremap x|', 'lnoremap g:a', 'lnoremap &l', 'lnoremap x=y', 'lnoremap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lnext ', 'lnext x', 'lnext x ', 'lnext x y', 'lnext! x', 'lnext +1 x', 'lnext $H', '1,3lnext x', 'lnext x|e y', 'lnext x|', 'lnext g:a', 'lnext &l', 'lnext x=y', 'lnext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lnewer ', 'lnewer x', 'lnewer x ', 'lnewer x y', 'lnewer! x', 'lnewer +1 x', 'lnewer $H', '1,3lnewer x', 'lnewer x|e y', 'lnewer x|', 'lnewer g:a', 'lnewer &l', 'lnewer x=y', 'lnewer /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lnfile ', 'lnfile x', 'lnfile x ', 'lnfile x y', 'lnfile! x', 'lnfile +1 x', 'lnfile $H', '1,3lnfile x', 'lnfile x|e y', 'lnfile x|', 'lnfile g:a', 'lnfile &l', 'lnfile x=y', 'lnfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['loadview ', 'loadview x', 'loadview x ', 'loadview x y', 'loadview! x', 'loadview +1 x', 'loadview $H', '1,3loadview x', 'loadview x|e y', 'loadview x|', 'loadview g:a', 'loadview &l', 'loadview x=y', 'loadview /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['loadkeymap ', 'loadkeymap x', 'loadkeymap x ', 'loadkeymap x y', 'loadkeymap! x', 'loadkeymap +1 x', 'loadkeymap $H', '1,3loadkeymap x', 'loadkeymap x|e y', 'loadkeymap x|', 'loadkeymap g:a', 'loadkeymap &l', 'loadkeymap x=y', 'loadkeymap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lockmarks ', 'lockmarks x', 'lockmarks x ', 'lockmarks x y', 'lockmarks! x', 'lockmarks +1 x', 'lockmarks $H', '1,3lockmarks x', 'lockmarks x|e y', 'lockmarks x|', 'lockmarks g:a', 'lockmarks &l', 'lockmarks x=y', 'lockmarks /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lockvar ', 'lockvar x', 'lockvar x ', 'lockvar x y', 'lockvar! x', 'lockvar +1 x', 'lockvar $H', '1,3lockvar x', 'lockvar x|e y', 'lockvar x|', 'lockvar g:a', 'lockvar &l', 'lockvar x=y', 'lockvar /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['log ', 'log x', 'log x ', 'log x y', 'log! x', 'log +1 x', 'log $H', '1,3log x', 'log x|e y', 'log x|', 'log g:a', 'log &l', 'log x=y', 'log /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lolder ', 'lolder x', 'lolder x ', 'lolder x y', 'lolder! x', 'lolder +1 x', 'lolder $H', '1,3lolder x', 'lolder x|e y', 'lolder x|', 'lolder g:a', 'lolder &l', 'lolder x=y', 'lolder /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lopen ', 'lopen x', 'lopen x ', 'lopen x y', 'lopen! x', 'lopen +1 x', 'lopen $H', '1,3lopen x', 'lopen x|e y', 'lopen x|', 'lopen g:a', 'lopen &l', 'lopen x=y', 'lopen /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lprevious ', 'lprevious x', 'lprevious x ', 'lprevious x y', 'lprevious! x', 'lprevious +1 x', 'lprevious $H', '1,3lprevious x', 'lprevious x|e y', 'lprevious x|', 'lprevious g:a', 'lprevious &l', 'lprevious x=y', 'lprevious /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lpfile ', 'lpfile x', 'lpfile x ', 'lpfile x y', 'lpfile! x', 'lpfile +1 x', 'lpfile $H', '1,3lpfile x', 'lpfile x|e y', 'lpfile x|', 'lpfile g:a', 'lpfile &l', 'lpfile x=y', 'lpfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lrewind ', 'lrewind x', 'lrewind x ', 'lrewind x y', 'lrewind! x', 'lrewind +1 x', 'lrewind $H', '1,3lrewind x', 'lrewind x|e y', 'lrewind x|', 'lrewind g:a', 'lrewind &l', 'lrewind x=y', 'lrewind /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ltag ', 'ltag x', 'ltag x ', 'ltag x y', 'ltag! x', 'ltag +1 x', 'ltag $H', '1,3ltag x', 'ltag x|e y', 'ltag x|', 'ltag g:a', 'ltag &l', 'ltag x=y', 'ltag /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lunmap ', 'lunmap x', 'lunmap x ', 'lunmap x y', 'lunmap! x', 'lunmap +1 x', 'lunmap $H', '1,3lunmap x', 'lunmap x|e y', 'lunmap x|', 'lunmap g:a', 'lunmap &l', 'lunmap x=y', 'lunmap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lua ', 'lua x', 'lua x ', 'lua x y', 'lua! x', 'lua +1 x', 'lua $H', '1,3lua x', 'lua x|e y', 'lua x|', 'lua g:a', 'lua &l', 'lua x=y', 'lua /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['luado ', 'luado x', 'luado x ', 'luado x y', 'luado! x', 'luado +1 x', 'luado $H', '1,3luado x', 'luado x|e y', 'luado x|', 'luado g:a', 'luado &l', 'luado x=y', 'luado /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['luafile ', 'luafile x', 'luafile x ', 'luafile x y', 'luafile! x', 'luafile +1 x', 'luafile $H', '1,3luafile x', 'luafile x|e y', 'luafile x|', 'luafile g:a', 'luafile &l', 'luafile x=y', 'luafile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lvimgrep ', 'lvimgrep x', 'lvimgrep x ', 'lvimgrep x y', 'lvimgrep! x', 'lvimgrep +1 x', 'lvimgrep $H', '1,3lvimgrep x', 'lvimgrep x|e y', 'lvimgrep x|', 'lvimgrep g:a', 'lvimgrep &l', 'lvimgrep x=y', 'lvimgrep /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lvimgrepadd ', 'lvimgrepadd x', 'lvimgrepadd x ', 'lvimgrepadd x y', 'lvimgrepadd! x', 'lvimgrepadd +1 x', 'lvimgrepadd $H', '1,3lvimgrepadd x', 'lvimgrepadd x|e y', 'lvimgrepadd x|', 'lvimgrepadd g:a', 'lvimgrepadd &l', 'lvimgrepadd x=y', 'lvimgrepadd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lwindow ', 'lwindow x', 'lwindow x ', 'lwindow x y', 'lwindow! x', 'lwindow +1 x', 'lwindow $H', '1,3lwindow x', 'lwindow x|e y', 'lwindow x|', 'lwindow g:a', 'lwindow &l', 'lwindow x=y', 'lwindow /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ls ', 'ls x', 'ls x ', 'ls x y', 'ls! x', 'ls +1 x', 'ls $H', '1,3ls x', 'ls x|e y', 'ls x|', 'ls g:a', 'ls &l', 'ls x=y', 'ls /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['lsp ', 'lsp x', 'lsp x ', 'lsp x y', 'lsp! x', 'lsp +1 x', 'lsp $H', '1,3lsp x', 'lsp x|e y', 'lsp x|', 'lsp g:a', 'lsp &l', 'lsp x=y', 'lsp /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['move ', 'move x', 'move x ', 'move x y', 'move! x', 'move +1 x', 'move $H', '1,3move x', 'move x|e y', 'move x|', 'move g:a', 'move &l', 'move x=y', 'move /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['mark ', 'mark x', 'mark x ', 'mark x y', 'mark! x', 'mark +1 x', 'mark $H', '1,3mark x', 'mark x|e y', 'mark x|', 'mark g:a', 'mark &l', 'mark x=y', 'mark /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['make ', 'make x', 'make x ', 'make x y', 'make! x', 'make +1 x', 'make $H', '1,3make x', 'make x|e y', 'make x|', 'make g:a', 'make &l', 'make x=y', 'make /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['map ', 'map x', 'map x ', 'map x y', 'map! x', 'map +1 x', 'map $H', '1,3map x', 'map x|e y', 'map x|', 'map g:a', 'map &l', 'map x=y', 'map /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['mapclear ', 'mapclear x', 'mapclear x ', 'mapclear x y', 'mapclear! x', 'mapclear +1 x', 'mapclear $H', '1,3mapclear x', 'mapclear x|e y', 'mapclear x|', 'mapclear g:a', 'mapclear &l', 'mapclear x=y', 'mapclear /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['marks ', 'marks x', 'marks x ', 'marks x y', 'marks! x', 'marks +1 x', 'marks $H', '1,3marks x', 'marks x|e y', 'marks x|', 'marks g:a', 'marks &l', 'marks x=y', 'marks /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['match ', 'match x', 'match x ', 'match x y', 'match! x', 'match +1 x', 'match $H', '1,3match x', 'match x|e y', 'match x|', 'match g:a', 'match &l', 'match x=y', 'match /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['messages ', 'messages x', 'messages x ', 'messages x y', 'messages! x', 'messages +1 x', 'messages $H', '1,3messages x', 'messages x|e y', 'messages x|', 'messages g:a', 'messages &l', 'messages x=y', 'messages /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['mkexrc ', 'mkexrc x', 'mkexrc x ', 'mkexrc x y', 'mkexrc! x', 'mkexrc +1 x', 'mkexrc $H', '1,3mkexrc x', 'mkexrc x|e y', 'mkexrc x|', 'mkexrc g:a', 'mkexrc &l', 'mkexrc x=y', 'mkexrc /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['mksession ', 'mksession x', 'mksession x ', 'mksession x y', 'mksession! x', 'mksession +1 x', 'mksession $H', '1,3mksession x', 'mksession x|e y', 'mksession x|', 'mksession g:a', 'mksession &l', 'mksession x=y', 'mksession /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['mkspell ', 'mkspell x', 'mkspell x ', 'mkspell x y', 'mkspell! x', 'mkspell +1 x', 'mkspell $H', '1,3mkspell x', 'mkspell x|e y', 'mkspell x|', 'mkspell g:a', 'mkspell &l', 'mkspell x=y', 'mkspell /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['mkvimrc ', 'mkvimrc x', 'mkvimrc x ', 'mkvimrc x y', 'mkvimrc! x', 'mkvimrc +1 x', 'mkvimrc $H', '1,3mkvimrc x', 'mkvimrc x|e y', 'mkvimrc x|', 'mkvimrc g:a', 'mkvimrc &l', 'mkvimrc x=y', 'mkvimrc /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['mkview ', 'mkview x', 'mkview x ', 'mkview x y', 'mkview! x', 'mkview +1 x', 'mkview $H', '1,3mkview x', 'mkview x|e y', 'mkview x|', 'mkview g:a', 'mkview &l', 'mkview x=y', 'mkview /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['mode ', 'mode x', 'mode x ', 'mode x y', 'mode! x', 'mode +1 x', 'mode $H', '1,3mode x', 'mode x|e y', 'mode x|', 'mode g:a', 'mode &l', 'mode x=y', 'mode /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['mzscheme ', 'mzscheme x', 'mzscheme x ', 'mzscheme x y', 'mzscheme! x', 'mzscheme +1 x', 'mzscheme $H', '1,3mzscheme x', 'mzscheme x|e y', 'mzscheme x|', 'mzscheme g:a', 'mzscheme &l', 'mzscheme x=y', 'mzscheme /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['mzfile ', 'mzfile x', 'mzfile x ', 'mzfile x y', 'mzfile! x', 'mzfile +1 x', 'mzfile $H', '1,3mzfile x', 'mzfile x|e y', 'mzfile x|', 'mzfile g:a', 'mzfile &l', 'mzfile x=y', 'mzfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['next ', 'next x', 'next x ', 'next x y', 'next! x', 'next +1 x', 'next $H', '1,3next x', 'next x|e y', 'next x|', 'next g:a', 'next &l', 'next x=y', 'next /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['new ', 'new x', 'new x ', 'new x y', 'new! x', 'new +1 x', 'new $H', '1,3new x', 'new x|e y', 'new x|', 'new g:a', 'new &l', 'new x=y', 'new /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['nmap ', 'nmap x', 'nmap x ', 'nmap x y', 'nmap! x', 'nmap +1 x', 'nmap $H', '1,3nmap x', 'nmap x|e y', 'nmap x|', 'nmap g:a', 'nmap &l', 'nmap x=y', 'nmap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['nmapclear ', 'nmapclear x', 'nmapclear x ', 'nmapclear x y', 'nmapclear! x', 'nmapclear +1 x', 'nmapclear $H', '1,3nmapclear x', 'nmapclear x|e y', 'nmapclear x|', 'nmapclear g:a', 'nmapclear &l', 'nmapclear x=y', 'nmapclear /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['nnoremap ', 'nnoremap x', 'nnoremap x ', 'nnoremap x y', 'nnoremap! x', 'nnoremap +1 x', 'nnoremap $H', '1,3nnoremap x', 'nnoremap x|e y', 'nnoremap x|', 'nnoremap g:a', 'nnoremap &l', 'nnoremap x=y', 'nnoremap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['noremap ', 'noremap x', 'noremap x ', 'noremap x y', 'noremap! x', 'noremap +1 x', 'noremap $H', '1,3noremap x', 'noremap x|e y', 'noremap x|', 'noremap g:a', 'noremap &l', 'noremap x=y', 'noremap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['noautocmd ', 'noautocmd x', 'noautocmd x ', 'noautocmd x y', 'noautocmd! x', 'noautocmd +1 x', 'noautocmd $H', '1,3noautocmd x', 'noautocmd x|e y', 'noautocmd x|', 'noautocmd g:a', 'noautocmd &l', 'noautocmd x=y', 'noautocmd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['nohlsearch ', 'nohlsearch x', 'nohlsearch x ', 'nohlsearch x y', 'nohlsearch! x', 'nohlsearch +1 x', 'nohlsearch $H', '1,3nohlsearch x', 'nohlsearch x|e y', 'nohlsearch x|', 'nohlsearch g:a', 'nohlsearch &l', 'nohlsearch x=y', 'nohlsearch /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['noreabbrev ', 'noreabbrev x', 'noreabbrev x ', 'noreabbrev x y', 'noreabbrev! x', 'noreabbrev +1 x', 'noreabbrev $H', '1,3noreabbrev x', 'noreabbrev x|e y', 'noreabbrev x|', 'noreabbrev g:a', 'noreabbrev &l', 'noreabbrev x=y', 'noreabbrev /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['noswapfile ', 'noswapfile x', 'noswapfile x ', 'noswapfile x y', 'noswapfile! x', 'noswapfile +1 x', 'noswapfile $H', '1,3noswapfile x', 'noswapfile x|e y', 'noswapfile x|', 'noswapfile g:a', 'noswapfile &l', 'noswapfile x=y', 'noswapfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['normal ', 'normal x', 'normal x ', 'normal x y', 'normal! x', 'normal +1 x', 'normal $H', '1,3normal x', 'normal x|e y', 'normal x|', 'normal g:a', 'normal &l', 'normal x=y', 'normal /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['number ', 'number x', 'number x ', 'number x y', 'number! x', 'number +1 x', 'number $H', '1,3number x', 'number x|e y', 'number x|', 'number g:a', 'number &l', 'number x=y', 'number /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['nunmap ', 'nunmap x', 'nunmap x ', 'nunmap x y', 'nunmap! x', 'nunmap +1 x', 'nunmap $H', '1,3nunmap x', 'nunmap x|e y', 'nunmap x|', 'nunmap g:a', 'nunmap &l', 'nunmap x=y', 'nunmap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['oldfiles ', 'oldfiles x', 'oldfiles x ', 'oldfiles x y', 'oldfiles! x', 'oldfiles +1 x', 'oldfiles $H', '1,3oldfiles x', 'oldfiles x|e y', 'oldfiles x|', 'oldfiles g:a', 'oldfiles &l', 'oldfiles x=y', 'oldfiles /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['omap ', 'omap x', 'omap x ', 'omap x y', 'omap! x', 'omap +1 x', 'omap $H', '1,3omap x', 'omap x|e y', 'omap x|', 'omap g:a', 'omap &l', 'omap x=y', 'omap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['omapclear ', 'omapclear x', 'omapclear x ', 'omapclear x y', 'omapclear! x', 'omapclear +1 x', 'omapclear $H', '1,3omapclear x', 'omapclear x|e y', 'omapclear x|', 'omapclear g:a', 'omapclear &l', 'omapclear x=y', 'omapclear /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['only ', 'only x', 'only x ', 'only x y', 'only! x', 'only +1 x', 'only $H', '1,3only x', 'only x|e y', 'only x|', 'only g:a', 'only &l', 'only x=y', 'only /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['onoremap ', 'onoremap x', 'onoremap x ', 'onoremap x y', 'onoremap! x', 'onoremap +1 x', 'onoremap $H', '1,3onoremap x', 'onoremap x|e y', 'onoremap x|', 'onoremap g:a', 'onoremap &l', 'onoremap x=y', 'onoremap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['options ', 'options x', 'options x ', 'options x y', 'options! x', 'options +1 x', 'options $H', '1,3options x', 'options x|e y', 'options x|', 'options g:a', 'options &l', 'options x=y', 'options /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ounmap ', 'ounmap x', 'ounmap x ', 'ounmap x y', 'ounmap! x', 'ounmap +1 x', 'ounmap $H', '1,3ounmap x', 'ounmap x|e y', 'ounmap x|', 'ounmap g:a', 'ounmap &l', 'ounmap x=y', 'ounmap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ownsyntax ', 'ownsyntax x', 'ownsyntax x ', 'ownsyntax x y', 'ownsyntax! x', 'ownsyntax +1 x', 'ownsyntax $H', '1,3ownsyntax x', 'ownsyntax x|e y', 'ownsyntax x|', 'ownsyntax g:a', 'ownsyntax &l', 'ownsyntax x=y', 'ownsyntax /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['print ', 'print x', 'print x ', 'print x y', 'print! x', 'print +1 x', 'print $H', '1,3print x', 'print x|e y', 'print x|', 'print g:a', 'print &l', 'print x=y', 'print /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['packadd ', 'packadd x', 'packadd x ', 'packadd x y', 'packadd! x', 'packadd +1 x', 'packadd $H', '1,3packadd x', 'packadd x|e y', 'packadd x|', 'packadd g:a', 'packadd &l', 'packadd x=y', 'packadd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['packloadall ', 'packloadall x', 'packloadall x ', 'packloadall x y', 'packloadall! x', 'packloadall +1 x', 'packloadall $H', '1,3packloadall x', 'packloadall x|e y', 'packloadall x|', 'packloadall g:a', 'packloadall &l', 'packloadall x=y', 'packloadall /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['pbuffer ', 'pbuffer x', 'pbuffer x ', 'pbuffer x y', 'pbuffer! x', 'pbuffer +1 x', 'pbuffer $H', '1,3pbuffer x', 'pbuffer x|e y', 'pbuffer x|', 'pbuffer g:a', 'pbuffer &l', 'pbuffer x=y', 'pbuffer /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['pclose ', 'pclose x', 'pclose x ', 'pclose x y', 'pclose! x', 'pclose +1 x', 'pclose $H', '1,3pclose x', 'pclose x|e y', 'pclose x|', 'pclose g:a', 'pclose &l', 'pclose x=y', 'pclose /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['perl ', 'perl x', 'perl x ', 'perl x y', 'perl! x', 'perl +1 x', 'perl $H', '1,3perl x', 'perl x|e y', 'perl x|', 'perl g:a', 'perl &l', 'perl x=y', 'perl /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['perldo ', 'perldo x', 'perldo x ', 'perldo x y', 'perldo! x', 'perldo +1 x', 'perldo $H', '1,3perldo x', 'perldo x|e y', 'perldo x|', 'perldo g:a', 'perldo &l', 'perldo x=y', 'perldo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['perlfile ', 'perlfile x', 'perlfile x ', 'perlfile x y', 'perlfile! x', 'perlfile +1 x', 'perlfile $H', '1,3perlfile x', 'perlfile x|e y', 'perlfile x|', 'perlfile g:a', 'perlfile &l', 'perlfile x=y', 'perlfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['pedit ', 'pedit x', 'pedit x ', 'pedit x y', 'pedit! x', 'pedit +1 x', 'pedit $H', '1,3pedit x', 'pedit x|e y', 'pedit x|', 'pedit g:a', 'pedit &l', 'pedit x=y', 'pedit /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['pop ', 'pop x', 'pop x ', 'pop x y', 'pop! x', 'pop +1 x', 'pop $H', '1,3pop x', 'pop x|e y', 'pop x|', 'pop g:a', 'pop &l', 'pop x=y', 'pop /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ppop ', 'ppop x', 'ppop x ', 'ppop x y', 'ppop! x', 'ppop +1 x', 'ppop $H', '1,3ppop x', 'ppop x|e y', 'ppop x|', 'ppop g:a', 'ppop &l', 'ppop x=y', 'ppop /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['preserve ', 'preserve x', 'preserve x ', 'preserve x y', 'preserve! x', 'preserve +1 x', 'preserve $H', '1,3preserve x', 'preserve x|e y', 'preserve x|', 'preserve g:a', 'preserve &l', 'preserve x=y', 'preserve /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['previous ', 'previous x', 'previous x ', 'previous x y', 'previous! x', 'previous +1 x', 'previous $H', '1,3previous x', 'previous x|e y', 'previous x|', 'previous g:a', 'previous &l', 'previous x=y', 'previous /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['profile ', 'profile x', 'profile x ', 'profile x y', 'profile! x', 'profile +1 x', 'profile $H', '1,3profile x', 'profile x|e y', 'profile x|', 'profile g:a', 'profile &l', 'profile x=y', 'profile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['profdel ', 'profdel x', 'profdel x ', 'profdel x y', 'profdel! x', 'profdel +1 x', 'profdel $H', '1,3profdel x', 'profdel x|e y', 'profdel x|', 'profdel g:a', 'profdel &l', 'profdel x=y', 'profdel /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['psearch ', 'psearch x', 'psearch x ', 'psearch x y', 'psearch! x', 'psearch +1 x', 'psearch $H', '1,3psearch x', 'psearch x|e y', 'psearch x|', 'psearch g:a', 'psearch &l', 'psearch x=y', 'psearch /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ptag ', 'ptag x', 'ptag x ', 'ptag x y', 'ptag! x', 'ptag +1 x', 'ptag $H', '1,3ptag x', 'ptag x|e y', 'ptag x|', 'ptag g:a', 'ptag &l', 'ptag x=y', 'ptag /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ptNext ', 'ptNext x', 'ptNext x ', 'ptNext x y', 'ptNext! x', 'ptNext +1 x', 'ptNext $H', '1,3ptNext x', 'ptNext x|e y', 'ptNext x|', 'ptNext g:a', 'ptNext &l', 'ptNext x=y', 'ptNext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ptfirst ', 'ptfirst x', 'ptfirst x ', 'ptfirst x y', 'ptfirst! x', 'ptfirst +1 x', 'ptfirst $H', '1,3ptfirst x', 'ptfirst x|e y', 'ptfirst x|', 'ptfirst g:a', 'ptfirst &l', 'ptfirst x=y', 'ptfirst /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ptjump ', 'ptjump x', 'ptjump x ', 'ptjump x y', 'ptjump! x', 'ptjump +1 x', 'ptjump $H', '1,3ptjump x', 'ptjump x|e y', 'ptjump x|', 'ptjump g:a', 'ptjump &l', 'ptjump x=y', 'ptjump /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ptlast ', 'ptlast x', 'ptlast x ', 'ptlast x y', 'ptlast! x', 'ptlast +1 x', 'ptlast $H', '1,3ptlast x', 'ptlast x|e y', 'ptlast x|', 'ptlast g:a', 'ptlast &l', 'ptlast x=y', 'ptlast /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ptnext ', 'ptnext x', 'ptnext x ', 'ptnext x y', 'ptnext! x', 'ptnext +1 x', 'ptnext $H', '1,3ptnext x', 'ptnext x|e y', 'ptnext x|', 'ptnext g:a', 'ptnext &l', 'ptnext x=y', 'ptnext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ptprevious ', 'ptprevious x', 'ptprevious x ', 'ptprevious x y', 'ptprevious! x', 'ptprevious +1 x', 'ptprevious $H', '1,3ptprevious x', 'ptprevious x|e y', 'ptprevious x|', 'ptprevious g:a', 'ptprevious &l', 'ptprevious x=y', 'ptprevious /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ptrewind ', 'ptrewind x', 'ptrewind x ', 'ptrewind x y', 'ptrewind! x', 'ptrewind +1 x', 'ptrewind $H', '1,3ptrewind x', 'ptrewind x|e y', 'ptrewind x|', 'ptrewind g:a', 'ptrewind &l', 'ptrewind x=y', 'ptrewind /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ptselect ', 'ptselect x', 'ptselect x ', 'ptselect x y', 'ptselect! x', 'ptselect +1 x', 'ptselect $H', '1,3ptselect x', 'ptselect x|e y', 'ptselect x|', 'ptselect g:a', 'ptselect &l', 'ptselect x=y', 'ptselect /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['put ', 'put x', 'put x ', 'put x y', 'put! x', 'put +1 x', 'put $H', '1,3put x', 'put x|e y', 'put x|', 'put g:a', 'put &l', 'put x=y', 'put /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['pwd ', 'pwd x', 'pwd x ', 'pwd x y', 'pwd! x', 'pwd +1 x', 'pwd $H', '1,3pwd x', 'pwd x|e y', 'pwd x|', 'pwd g:a', 'pwd &l', 'pwd x=y', 'pwd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['python ', 'python x', 'python x ', 'python x y', 'python! x', 'python +1 x', 'python $H', '1,3python x', 'python x|e y', 'python x|', 'python g:a', 'python &l', 'python x=y', 'python /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['pydo ', 'pydo x', 'pydo x ', 'pydo x y', 'pydo! x', 'pydo +1 x', 'pydo $H', '1,3pydo x', 'pydo x|e y', 'pydo x|', 'pydo g:a', 'pydo &l', 'pydo x=y', 'pydo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['pyfile ', 'pyfile x', 'pyfile x ', 'pyfile x y', 'pyfile! x', 'pyfile +1 x', 'pyfile $H', '1,3pyfile x', 'pyfile x|e y', 'pyfile x|', 'pyfile g:a', 'pyfile &l', 'pyfile x=y', 'pyfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['py3 ', 'py3 x', 'py3 x ', 'py3 x y', 'py3! x', 'py3 +1 x', 'py3 $H', '1,3py3 x', 'py3 x|e y', 'py3 x|', 'py3 g:a', 'py3 &l', 'py3 x=y', 'py3 /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['py3do ', 'py3do x', 'py3do x ', 'py3do x y', 'py3do! x', 'py3do +1 x', 'py3do $H', '1,3py3do x', 'py3do x|e y', 'py3do x|', 'py3do g:a', 'py3do &l', 'py3do x=y', 'py3do /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['python3 ', 'python3 x', 'python3 x ', 'python3 x y', 'python3! x', 'python3 +1 x', 'python3 $H', '1,3python3 x', 'python3 x|e y', 'python3 x|', 'python3 g:a', 'python3 &l', 'python3 x=y', 'python3 /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['py3file ', 'py3file x', 'py3file x ', 'py3file x y', 'py3file! x', 'py3file +1 x', 'py3file $H', '1,3py3file x', 'py3file x|e y', 'py3file x|', 'py3file g:a', 'py3file &l', 'py3file x=y', 'py3file /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['pyx ', 'pyx x', 'pyx x ', 'pyx x y', 'pyx! x', 'pyx +1 x', 'pyx $H', '1,3pyx x', 'pyx x|e y', 'pyx x|', 'pyx g:a', 'pyx &l', 'pyx x=y', 'pyx /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['pyxdo ', 'pyxdo x', 'pyxdo x ', 'pyxdo x y', 'pyxdo! x', 'pyxdo +1 x', 'pyxdo $H', '1,3pyxdo x', 'pyxdo x|e y', 'pyxdo x|', 'pyxdo g:a', 'pyxdo &l', 'pyxdo x=y', 'pyxdo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['pythonx ', 'pythonx x', 'pythonx x ', 'pythonx x y', 'pythonx! x', 'pythonx +1 x', 'pythonx $H', '1,3pythonx x', 'pythonx x|e y', 'pythonx x|', 'pythonx g:a', 'pythonx &l', 'pythonx x=y', 'pythonx /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['pyxfile ', 'pyxfile x', 'pyxfile x ', 'pyxfile x y', 'pyxfile! x', 'pyxfile +1 x', 'pyxfile $H', '1,3pyxfile x', 'pyxfile x|e y', 'pyxfile x|', 'pyxfile g:a', 'pyxfile &l', 'pyxfile x=y', 'pyxfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['quit ', 'quit x', 'quit x ', 'quit x y', 'quit! x', 'quit +1 x', 'quit $H', '1,3quit x', 'quit x|e y', 'quit x|', 'quit g:a', 'quit &l', 'quit x=y', 'quit /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['quitall ', 'quitall x', 'quitall x ', 'quitall x y', 'quitall! x', 'quitall +1 x', 'quitall $H', '1,3quitall x', 'quitall x|e y', 'quitall x|', 'quitall g:a', 'quitall &l', 'quitall x=y', 'quitall /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['qall ', 'qall x', 'qall x ', 'qall x y', 'qall! x', 'qall +1 x', 'qall $H', '1,3qall x', 'qall x|e y', 'qall x|', 'qall g:a', 'qall &l', 'qall x=y', 'qall /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['read ', 'read x', 'read x ', 'read x y', 'read! x', 'read +1 x', 'read $H', '1,3read x', 'read x|e y', 'read x|', 'read g:a', 'read &l', 'read x=y', 'read /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['recover ', 'recover x', 'recover x ', 'recover x y', 'recover! x', 'recover +1 x', 'recover $H', '1,3recover x', 'recover x|e y', 'recover x|', 'recover g:a', 'recover &l', 'recover x=y', 'recover /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['redo ', 'redo x', 'redo x ', 'redo x y', 'redo! x', 'redo +1 x', 'redo $H', '1,3redo x', 'redo x|e y', 'redo x|', 'redo g:a', 'redo &l', 'redo x=y', 'redo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['redir ', 'redir x', 'redir x ', 'redir x y', 'redir! x', 'redir +1 x', 'redir $H', '1,3redir x', 'redir x|e y', 'redir x|', 'redir g:a', 'redir &l', 'redir x=y', 'redir /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['redraw ', 'redraw x', 'redraw x ', 'redraw x y', 'redraw! x', 'redraw +1 x', 'redraw $H', '1,3redraw x', 'redraw x|e y', 'redraw x|', 'redraw g:a', 'redraw &l', 'redraw x=y', 'redraw /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['redrawstatus ', 'redrawstatus x', 'redrawstatus x ', 'redrawstatus x y', 'redrawstatus! x', 'redrawstatus +1 x', 'redrawstatus $H', '1,3redrawstatus x', 'redrawstatus x|e y', 'redrawstatus x|', 'redrawstatus g:a', 'redrawstatus &l', 'redrawstatus x=y', 'redrawstatus /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['redrawtabline ', 'redrawtabline x', 'redrawtabline x ', 'redrawtabline x y', 'redrawtabline! x', 'redrawtabline +1 x', 'redrawtabline $H', '1,3redrawtabline x', 'redrawtabline x|e y', 'redrawtabline x|', 'redrawtabline g:a', 'redrawtabline &l', 'redrawtabline x=y', 'redrawtabline /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['registers ', 'registers x', 'registers x ', 'registers x y', 'registers! x', 'registers +1 x', 'registers $H', '1,3registers x', 'registers x|e y', 'registers x|', 'registers g:a', 'registers &l', 'registers x=y', 'registers /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['resize ', 'resize x', 'resize x ', 'resize x y', 'resize! x', 'resize +1 x', 'resize $H', '1,3resize x', 'resize x|e y', 'resize x|', 'resize g:a', 'resize &l', 'resize x=y', 'resize /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['restart ', 'restart x', 'restart x ', 'restart x y', 'restart! x', 'restart +1 x', 'restart $H', '1,3restart x', 'restart x|e y', 'restart x|', 'restart g:a', 'restart &l', 'restart x=y', 'restart /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['retab ', 'retab x', 'retab x ', 'retab x y', 'retab! x', 'retab +1 x', 'retab $H', '1,3retab x', 'retab x|e y', 'retab x|', 'retab g:a', 'retab &l', 'retab x=y', 'retab /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['return ', 'return x', 'return x ', 'return x y', 'return! x', 'return +1 x', 'return $H', '1,3return x', 'return x|e y', 'return x|', 'return g:a', 'return &l', 'return x=y', 'return /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['rewind ', 'rewind x', 'rewind x ', 'rewind x y', 'rewind! x', 'rewind +1 x', 'rewind $H', '1,3rewind x', 'rewind x|e y', 'rewind x|', 'rewind g:a', 'rewind &l', 'rewind x=y', 'rewind /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['right ', 'right x', 'right x ', 'right x y', 'right! x', 'right +1 x', 'right $H', '1,3right x', 'right x|e y', 'right x|', 'right g:a', 'right &l', 'right x=y', 'right /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['rightbelow ', 'rightbelow x', 'rightbelow x ', 'rightbelow x y', 'rightbelow! x', 'rightbelow +1 x', 'rightbelow $H', '1,3rightbelow x', 'rightbelow x|e y', 'rightbelow x|', 'rightbelow g:a', 'rightbelow &l', 'rightbelow x=y', 'rightbelow /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['rshada ', 'rshada x', 'rshada x ', 'rshada x y', 'rshada! x', 'rshada +1 x', 'rshada $H', '1,3rshada x', 'rshada x|e y', 'rshada x|', 'rshada g:a', 'rshada &l', 'rshada x=y', 'rshada /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['runtime ', 'runtime x', 'runtime x ', 'runtime x y', 'runtime! x', 'runtime +1 x', 'runtime $H', '1,3runtime x', 'runtime x|e y', 'runtime x|', 'runtime g:a', 'runtime &l', 'runtime x=y', 'runtime /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['rundo ', 'rundo x', 'rundo x ', 'rundo x y', 'rundo! x', 'rundo +1 x', 'rundo $H', '1,3rundo x', 'rundo x|e y', 'rundo x|', 'rundo g:a', 'rundo &l', 'rundo x=y', 'rundo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['ruby ', 'ruby x', 'ruby x ', 'ruby x y', 'ruby! x', 'ruby +1 x', 'ruby $H', '1,3ruby x', 'ruby x|e y', 'ruby x|', 'ruby g:a', 'ruby &l', 'ruby x=y', 'ruby /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['rubydo ', 'rubydo x', 'rubydo x ', 'rubydo x y', 'rubydo! x', 'rubydo +1 x', 'rubydo $H', '1,3rubydo x', 'rubydo x|e y', 'rubydo x|', 'rubydo g:a', 'rubydo &l', 'rubydo x=y', 'rubydo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['rubyfile ', 'rubyfile x', 'rubyfile x ', 'rubyfile x y', 'rubyfile! x', 'rubyfile +1 x', 'rubyfile $H', '1,3rubyfile x', 'rubyfile x|e y', 'rubyfile x|', 'rubyfile g:a', 'rubyfile &l', 'rubyfile x=y', 'rubyfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['rviminfo ', 'rviminfo x', 'rviminfo x ', 'rviminfo x y', 'rviminfo! x', 'rviminfo +1 x', 'rviminfo $H', '1,3rviminfo x', 'rviminfo x|e y', 'rviminfo x|', 'rviminfo g:a', 'rviminfo &l', 'rviminfo x=y', 'rviminfo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['substitute ', 'substitute x', 'substitute x ', 'substitute x y', 'substitute! x', 'substitute +1 x', 'substitute $H', '1,3substitute x', 'substitute x|e y', 'substitute x|', 'substitute g:a', 'substitute &l', 'substitute x=y', 'substitute /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sNext ', 'sNext x', 'sNext x ', 'sNext x y', 'sNext! x', 'sNext +1 x', 'sNext $H', '1,3sNext x', 'sNext x|e y', 'sNext x|', 'sNext g:a', 'sNext &l', 'sNext x=y', 'sNext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sargument ', 'sargument x', 'sargument x ', 'sargument x y', 'sargument! x', 'sargument +1 x', 'sargument $H', '1,3sargument x', 'sargument x|e y', 'sargument x|', 'sargument g:a', 'sargument &l', 'sargument x=y', 'sargument /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sall ', 'sall x', 'sall x ', 'sall x y', 'sall! x', 'sall +1 x', 'sall $H', '1,3sall x', 'sall x|e y', 'sall x|', 'sall g:a', 'sall &l', 'sall x=y', 'sall /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sandbox ', 'sandbox x', 'sandbox x ', 'sandbox x y', 'sandbox! x', 'sandbox +1 x', 'sandbox $H', '1,3sandbox x', 'sandbox x|e y', 'sandbox x|', 'sandbox g:a', 'sandbox &l', 'sandbox x=y', 'sandbox /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['saveas ', 'saveas x', 'saveas x ', 'saveas x y', 'saveas! x', 'saveas +1 x', 'saveas $H', '1,3saveas x', 'saveas x|e y', 'saveas x|', 'saveas g:a', 'saveas &l', 'saveas x=y', 'saveas /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sbuffer ', 'sbuffer x', 'sbuffer x ', 'sbuffer x y', 'sbuffer! x', 'sbuffer +1 x', 'sbuffer $H', '1,3sbuffer x', 'sbuffer x|e y', 'sbuffer x|', 'sbuffer g:a', 'sbuffer &l', 'sbuffer x=y', 'sbuffer /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sbNext ', 'sbNext x', 'sbNext x ', 'sbNext x y', 'sbNext! x', 'sbNext +1 x', 'sbNext $H', '1,3sbNext x', 'sbNext x|e y', 'sbNext x|', 'sbNext g:a', 'sbNext &l', 'sbNext x=y', 'sbNext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sball ', 'sball x', 'sball x ', 'sball x y', 'sball! x', 'sball +1 x', 'sball $H', '1,3sball x', 'sball x|e y', 'sball x|', 'sball g:a', 'sball &l', 'sball x=y', 'sball /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sbfirst ', 'sbfirst x', 'sbfirst x ', 'sbfirst x y', 'sbfirst! x', 'sbfirst +1 x', 'sbfirst $H', '1,3sbfirst x', 'sbfirst x|e y', 'sbfirst x|', 'sbfirst g:a', 'sbfirst &l', 'sbfirst x=y', 'sbfirst /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sblast ', 'sblast x', 'sblast x ', 'sblast x y', 'sblast! x', 'sblast +1 x', 'sblast $H', '1,3sblast x', 'sblast x|e y', 'sblast x|', 'sblast g:a', 'sblast &l', 'sblast x=y', 'sblast /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sbmodified ', 'sbmodified x', 'sbmodified x ', 'sbmodified x y', 'sbmodified! x', 'sbmodified +1 x', 'sbmodified $H', '1,3sbmodified x', 'sbmodified x|e y', 'sbmodified x|', 'sbmodified g:a', 'sbmodified &l', 'sbmodified x=y', 'sbmodified /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sbnext ', 'sbnext x', 'sbnext x ', 'sbnext x y', 'sbnext! x', 'sbnext +1 x', 'sbnext $H', '1,3sbnext x', 'sbnext x|e y', 'sbnext x|', 'sbnext g:a', 'sbnext &l', 'sbnext x=y', 'sbnext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sbprevious ', 'sbprevious x', 'sbprevious x ', 'sbprevious x y', 'sbprevious! x', 'sbprevious +1 x', 'sbprevious $H', '1,3sbprevious x', 'sbprevious x|e y', 'sbprevious x|', 'sbprevious g:a', 'sbprevious &l', 'sbprevious x=y', 'sbprevious /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sbrewind ', 'sbrewind x', 'sbrewind x ', 'sbrewind x y', 'sbrewind! x', 'sbrewind +1 x', 'sbrewind $H', '1,3sbrewind x', 'sbrewind x|e y', 'sbrewind x|', 'sbrewind g:a', 'sbrewind &l', 'sbrewind x=y', 'sbrewind /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['scriptnames ', 'scriptnames x', 'scriptnames x ', 'scriptnames x y', 'scriptnames! x', 'scriptnames +1 x', 'scriptnames $H', '1,3scriptnames x', 'scriptnames x|e y', 'scriptnames x|', 'scriptnames g:a', 'scriptnames &l', 'scriptnames x=y', 'scriptnames /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['scriptencoding ', 'scriptencoding x', 'scriptencoding x ', 'scriptencoding x y', 'scriptencoding! x', 'scriptencoding +1 x', 'scriptencoding $H', '1,3scriptencoding x', 'scriptencoding x|e y', 'scriptencoding x|', 'scriptencoding g:a', 'scriptencoding &l', 'scriptencoding x=y', 'scriptencoding /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['set ', 'set x', 'set x ', 'set x y', 'set! x', 'set +1 x', 'set $H', '1,3set x', 'set x|e y', 'set x|', 'set g:a', 'set &l', 'set x=y', 'set /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['setfiletype ', 'setfiletype x', 'setfiletype x ', 'setfiletype x y', 'setfiletype! x', 'setfiletype +1 x', 'setfiletype $H', '1,3setfiletype x', 'setfiletype x|e y', 'setfiletype x|', 'setfiletype g:a', 'setfiletype &l', 'setfiletype x=y', 'setfiletype /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['setglobal ', 'setglobal x', 'setglobal x ', 'setglobal x y', 'setglobal! x', 'setglobal +1 x', 'setglobal $H', '1,3setglobal x', 'setglobal x|e y', 'setglobal x|', 'setglobal g:a', 'setglobal &l', 'setglobal x=y', 'setglobal /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['setlocal ', 'setlocal x', 'setlocal x ', 'setlocal x y', 'setlocal! x', 'setlocal +1 x', 'setlocal $H', '1,3setlocal x', 'setlocal x|e y', 'setlocal x|', 'setlocal g:a', 'setlocal &l', 'setlocal x=y', 'setlocal /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sfind ', 'sfind x', 'sfind x ', 'sfind x y', 'sfind! x', 'sfind +1 x', 'sfind $H', '1,3sfind x', 'sfind x|e y', 'sfind x|', 'sfind g:a', 'sfind &l', 'sfind x=y', 'sfind /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sfirst ', 'sfirst x', 'sfirst x ', 'sfirst x y', 'sfirst! x', 'sfirst +1 x', 'sfirst $H', '1,3sfirst x', 'sfirst x|e y', 'sfirst x|', 'sfirst g:a', 'sfirst &l', 'sfirst x=y', 'sfirst /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['simalt ', 'simalt x', 'simalt x ', 'simalt x y', 'simalt! x', 'simalt +1 x', 'simalt $H', '1,3simalt x', 'simalt x|e y', 'simalt x|', 'simalt g:a', 'simalt &l', 'simalt x=y', 'simalt /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sign ', 'sign x', 'sign x ', 'sign x y', 'sign! x', 'sign +1 x', 'sign $H', '1,3sign x', 'sign x|e y', 'sign x|', 'sign g:a', 'sign &l', 'sign x=y', 'sign /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['silent ', 'silent x', 'silent x ', 'silent x y', 'silent! x', 'silent +1 x', 'silent $H', '1,3silent x', 'silent x|e y', 'silent x|', 'silent g:a', 'silent &l', 'silent x=y', 'silent /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sleep ', 'sleep x', 'sleep x ', 'sleep x y', 'sleep! x', 'sleep +1 x', 'sleep $H', '1,3sleep x', 'sleep x|e y', 'sleep x|', 'sleep g:a', 'sleep &l', 'sleep x=y', 'sleep /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['slast ', 'slast x', 'slast x ', 'slast x y', 'slast! x', 'slast +1 x', 'slast $H', '1,3slast x', 'slast x|e y', 'slast x|', 'slast g:a', 'slast &l', 'slast x=y', 'slast /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['smagic ', 'smagic x', 'smagic x ', 'smagic x y', 'smagic! x', 'smagic +1 x', 'smagic $H', '1,3smagic x', 'smagic x|e y', 'smagic x|', 'smagic g:a', 'smagic &l', 'smagic x=y', 'smagic /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['smap ', 'smap x', 'smap x ', 'smap x y', 'smap! x', 'smap +1 x', 'smap $H', '1,3smap x', 'smap x|e y', 'smap x|', 'smap g:a', 'smap &l', 'smap x=y', 'smap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['smapclear ', 'smapclear x', 'smapclear x ', 'smapclear x y', 'smapclear! x', 'smapclear +1 x', 'smapclear $H', '1,3smapclear x', 'smapclear x|e y', 'smapclear x|', 'smapclear g:a', 'smapclear &l', 'smapclear x=y', 'smapclear /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['snext ', 'snext x', 'snext x ', 'snext x y', 'snext! x', 'snext +1 x', 'snext $H', '1,3snext x', 'snext x|e y', 'snext x|', 'snext g:a', 'snext &l', 'snext x=y', 'snext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['snomagic ', 'snomagic x', 'snomagic x ', 'snomagic x y', 'snomagic! x', 'snomagic +1 x', 'snomagic $H', '1,3snomagic x', 'snomagic x|e y', 'snomagic x|', 'snomagic g:a', 'snomagic &l', 'snomagic x=y', 'snomagic /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['snoremap ', 'snoremap x', 'snoremap x ', 'snoremap x y', 'snoremap! x', 'snoremap +1 x', 'snoremap $H', '1,3snoremap x', 'snoremap x|e y', 'snoremap x|', 'snoremap g:a', 'snoremap &l', 'snoremap x=y', 'snoremap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['source ', 'source x', 'source x ', 'source x y', 'source! x', 'source +1 x', 'source $H', '1,3source x', 'source x|e y', 'source x|', 'source g:a', 'source &l', 'source x=y', 'source /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sort ', 'sort x', 'sort x ', 'sort x y', 'sort! x', 'sort +1 x', 'sort $H', '1,3sort x', 'sort x|e y', 'sort x|', 'sort g:a', 'sort &l', 'sort x=y', 'sort /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['split ', 'split x', 'split x ', 'split x y', 'split! x', 'split +1 x', 'split $H', '1,3split x', 'split x|e y', 'split x|', 'split g:a', 'split &l', 'split x=y', 'split /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['spellgood ', 'spellgood x', 'spellgood x ', 'spellgood x y', 'spellgood! x', 'spellgood +1 x', 'spellgood $H', '1,3spellgood x', 'spellgood x|e y', 'spellgood x|', 'spellgood g:a', 'spellgood &l', 'spellgood x=y', 'spellgood /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['spelldump ', 'spelldump x', 'spelldump x ', 'spelldump x y', 'spelldump! x', 'spelldump +1 x', 'spelldump $H', '1,3spelldump x', 'spelldump x|e y', 'spelldump x|', 'spelldump g:a', 'spelldump &l', 'spelldump x=y', 'spelldump /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['spellinfo ', 'spellinfo x', 'spellinfo x ', 'spellinfo x y', 'spellinfo! x', 'spellinfo +1 x', 'spellinfo $H', '1,3spellinfo x', 'spellinfo x|e y', 'spellinfo x|', 'spellinfo g:a', 'spellinfo &l', 'spellinfo x=y', 'spellinfo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['spellrepall ', 'spellrepall x', 'spellrepall x ', 'spellrepall x y', 'spellrepall! x', 'spellrepall +1 x', 'spellrepall $H', '1,3spellrepall x', 'spellrepall x|e y', 'spellrepall x|', 'spellrepall g:a', 'spellrepall &l', 'spellrepall x=y', 'spellrepall /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['spellrare ', 'spellrare x', 'spellrare x ', 'spellrare x y', 'spellrare! x', 'spellrare +1 x', 'spellrare $H', '1,3spellrare x', 'spellrare x|e y', 'spellrare x|', 'spellrare g:a', 'spellrare &l', 'spellrare x=y', 'spellrare /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['spellundo ', 'spellundo x', 'spellundo x ', 'spellundo x y', 'spellundo! x', 'spellundo +1 x', 'spellundo $H', '1,3spellundo x', 'spellundo x|e y', 'spellundo x|', 'spellundo g:a', 'spellundo &l', 'spellundo x=y', 'spellundo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['spellwrong ', 'spellwrong x', 'spellwrong x ', 'spellwrong x y', 'spellwrong! x', 'spellwrong +1 x', 'spellwrong $H', '1,3spellwrong x', 'spellwrong x|e y', 'spellwrong x|', 'spellwrong g:a', 'spellwrong &l', 'spellwrong x=y', 'spellwrong /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sprevious ', 'sprevious x', 'sprevious x ', 'sprevious x y', 'sprevious! x', 'sprevious +1 x', 'sprevious $H', '1,3sprevious x', 'sprevious x|e y', 'sprevious x|', 'sprevious g:a', 'sprevious &l', 'sprevious x=y', 'sprevious /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['srewind ', 'srewind x', 'srewind x ', 'srewind x y', 'srewind! x', 'srewind +1 x', 'srewind $H', '1,3srewind x', 'srewind x|e y', 'srewind x|', 'srewind g:a', 'srewind &l', 'srewind x=y', 'srewind /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['stop ', 'stop x', 'stop x ', 'stop x y', 'stop! x', 'stop +1 x', 'stop $H', '1,3stop x', 'stop x|e y', 'stop x|', 'stop g:a', 'stop &l', 'stop x=y', 'stop /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['stag ', 'stag x', 'stag x ', 'stag x y', 'stag! x', 'stag +1 x', 'stag $H', '1,3stag x', 'stag x|e y', 'stag x|', 'stag g:a', 'stag &l', 'stag x=y', 'stag /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['startinsert ', 'startinsert x', 'startinsert x ', 'startinsert x y', 'startinsert! x', 'startinsert +1 x', 'startinsert $H', '1,3startinsert x', 'startinsert x|e y', 'startinsert x|', 'startinsert g:a', 'startinsert &l', 'startinsert x=y', 'startinsert /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['startgreplace ', 'startgreplace x', 'startgreplace x ', 'startgreplace x y', 'startgreplace! x', 'startgreplace +1 x', 'startgreplace $H', '1,3startgreplace x', 'startgreplace x|e y', 'startgreplace x|', 'startgreplace g:a', 'startgreplace &l', 'startgreplace x=y', 'startgreplace /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['startreplace ', 'startreplace x', 'startreplace x ', 'startreplace x y', 'startreplace! x', 'startreplace +1 x', 'startreplace $H', '1,3startreplace x', 'startreplace x|e y', 'startreplace x|', 'startreplace g:a', 'startreplace &l', 'startreplace x=y', 'startreplace /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['stopinsert ', 'stopinsert x', 'stopinsert x ', 'stopinsert x y', 'stopinsert! x', 'stopinsert +1 x', 'stopinsert $H', '1,3stopinsert x', 'stopinsert x|e y', 'stopinsert x|', 'stopinsert g:a', 'stopinsert &l', 'stopinsert x=y', 'stopinsert /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['stjump ', 'stjump x', 'stjump x ', 'stjump x y', 'stjump! x', 'stjump +1 x', 'stjump $H', '1,3stjump x', 'stjump x|e y', 'stjump x|', 'stjump g:a', 'stjump &l', 'stjump x=y', 'stjump /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['stselect ', 'stselect x', 'stselect x ', 'stselect x y', 'stselect! x', 'stselect +1 x', 'stselect $H', '1,3stselect x', 'stselect x|e y', 'stselect x|', 'stselect g:a', 'stselect &l', 'stselect x=y', 'stselect /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sunhide ', 'sunhide x', 'sunhide x ', 'sunhide x y', 'sunhide! x', 'sunhide +1 x', 'sunhide $H', '1,3sunhide x', 'sunhide x|e y', 'sunhide x|', 'sunhide g:a', 'sunhide &l', 'sunhide x=y', 'sunhide /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sunmap ', 'sunmap x', 'sunmap x ', 'sunmap x y', 'sunmap! x', 'sunmap +1 x', 'sunmap $H', '1,3sunmap x', 'sunmap x|e y', 'sunmap x|', 'sunmap g:a', 'sunmap &l', 'sunmap x=y', 'sunmap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['suspend ', 'suspend x', 'suspend x ', 'suspend x y', 'suspend! x', 'suspend +1 x', 'suspend $H', '1,3suspend x', 'suspend x|e y', 'suspend x|', 'suspend g:a', 'suspend &l', 'suspend x=y', 'suspend /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['sview ', 'sview x', 'sview x ', 'sview x y', 'sview! x', 'sview +1 x', 'sview $H', '1,3sview x', 'sview x|e y', 'sview x|', 'sview g:a', 'sview &l', 'sview x=y', 'sview /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['swapname ', 'swapname x', 'swapname x ', 'swapname x y', 'swapname! x', 'swapname +1 x', 'swapname $H', '1,3swapname x', 'swapname x|e y', 'swapname x|', 'swapname g:a', 'swapname &l', 'swapname x=y', 'swapname /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['syntax ', 'syntax x', 'syntax x ', 'syntax x y', 'syntax! x', 'syntax +1 x', 'syntax $H', '1,3syntax x', 'syntax x|e y', 'syntax x|', 'syntax g:a', 'syntax &l', 'syntax x=y', 'syntax /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['syntime ', 'syntime x', 'syntime x ', 'syntime x y', 'syntime! x', 'syntime +1 x', 'syntime $H', '1,3syntime x', 'syntime x|e y', 'syntime x|', 'syntime g:a', 'syntime &l', 'syntime x=y', 'syntime /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['syncbind ', 'syncbind x', 'syncbind x ', 'syncbind x y', 'syncbind! x', 'syncbind +1 x', 'syncbind $H', '1,3syncbind x', 'syncbind x|e y', 'syncbind x|', 'syncbind g:a', 'syncbind &l', 'syncbind x=y', 'syncbind /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['t ', 't x', 't x ', 't x y', 't! x', 't +1 x', 't $H', '1,3t x', 't x|e y', 't x|', 't g:a', 't &l', 't x=y', 't /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tcd ', 'tcd x', 'tcd x ', 'tcd x y', 'tcd! x', 'tcd +1 x', 'tcd $H', '1,3tcd x', 'tcd x|e y', 'tcd x|', 'tcd g:a', 'tcd &l', 'tcd x=y', 'tcd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tchdir ', 'tchdir x', 'tchdir x ', 'tchdir x y', 'tchdir! x', 'tchdir +1 x', 'tchdir $H', '1,3tchdir x', 'tchdir x|e y', 'tchdir x|', 'tchdir g:a', 'tchdir &l', 'tchdir x=y', 'tchdir /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tNext ', 'tNext x', 'tNext x ', 'tNext x y', 'tNext! x', 'tNext +1 x', 'tNext $H', '1,3tNext x', 'tNext x|e y', 'tNext x|', 'tNext g:a', 'tNext &l', 'tNext x=y', 'tNext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tag ', 'tag x', 'tag x ', 'tag x y', 'tag! x', 'tag +1 x', 'tag $H', '1,3tag x', 'tag x|e y', 'tag x|', 'tag g:a', 'tag &l', 'tag x=y', 'tag /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tags ', 'tags x', 'tags x ', 'tags x y', 'tags! x', 'tags +1 x', 'tags $H', '1,3tags x', 'tags x|e y', 'tags x|', 'tags g:a', 'tags &l', 'tags x=y', 'tags /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tab ', 'tab x', 'tab x ', 'tab x y', 'tab! x', 'tab +1 x', 'tab $H', '1,3tab x', 'tab x|e y', 'tab x|', 'tab g:a', 'tab &l', 'tab x=y', 'tab /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tabclose ', 'tabclose x', 'tabclose x ', 'tabclose x y', 'tabclose! x', 'tabclose +1 x', 'tabclose $H', '1,3tabclose x', 'tabclose x|e y', 'tabclose x|', 'tabclose g:a', 'tabclose &l', 'tabclose x=y', 'tabclose /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tabdo ', 'tabdo x', 'tabdo x ', 'tabdo x y', 'tabdo! x', 'tabdo +1 x', 'tabdo $H', '1,3tabdo x', 'tabdo x|e y', 'tabdo x|', 'tabdo g:a', 'tabdo &l', 'tabdo x=y', 'tabdo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tabedit ', 'tabedit x', 'tabedit x ', 'tabedit x y', 'tabedit! x', 'tabedit +1 x', 'tabedit $H', '1,3tabedit x', 'tabedit x|e y', 'tabedit x|', 'tabedit g:a', 'tabedit &l', 'tabedit x=y', 'tabedit /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tabfind ', 'tabfind x', 'tabfind x ', 'tabfind x y', 'tabfind! x', 'tabfind +1 x', 'tabfind $H', '1,3tabfind x', 'tabfind x|e y', 'tabfind x|', 'tabfind g:a', 'tabfind &l', 'tabfind x=y', 'tabfind /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tabfirst ', 'tabfirst x', 'tabfirst x ', 'tabfirst x y', 'tabfirst! x', 'tabfirst +1 x', 'tabfirst $H', '1,3tabfirst x', 'tabfirst x|e y', 'tabfirst x|', 'tabfirst g:a', 'tabfirst &l', 'tabfirst x=y', 'tabfirst /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tabmove ', 'tabmove x', 'tabmove x ', 'tabmove x y', 'tabmove! x', 'tabmove +1 x', 'tabmove $H', '1,3tabmove x', 'tabmove x|e y', 'tabmove x|', 'tabmove g:a', 'tabmove &l', 'tabmove x=y', 'tabmove /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tablast ', 'tablast x', 'tablast x ', 'tablast x y', 'tablast! x', 'tablast +1 x', 'tablast $H', '1,3tablast x', 'tablast x|e y', 'tablast x|', 'tablast g:a', 'tablast &l', 'tablast x=y', 'tablast /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tabnext ', 'tabnext x', 'tabnext x ', 'tabnext x y', 'tabnext! x', 'tabnext +1 x', 'tabnext $H', '1,3tabnext x', 'tabnext x|e y', 'tabnext x|', 'tabnext g:a', 'tabnext &l', 'tabnext x=y', 'tabnext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tabnew ', 'tabnew x', 'tabnew x ', 'tabnew x y', 'tabnew! x', 'tabnew +1 x', 'tabnew $H', '1,3tabnew x', 'tabnew x|e y', 'tabnew x|', 'tabnew g:a', 'tabnew &l', 'tabnew x=y', 'tabnew /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tabonly ', 'tabonly x', 'tabonly x ', 'tabonly x y', 'tabonly! x', 'tabonly +1 x', 'tabonly $H', '1,3tabonly x', 'tabonly x|e y', 'tabonly x|', 'tabonly g:a', 'tabonly &l', 'tabonly x=y', 'tabonly /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tabprevious ', 'tabprevious x', 'tabprevious x ', 'tabprevious x y', 'tabprevious! x', 'tabprevious +1 x', 'tabprevious $H', '1,3tabprevious x', 'tabprevious x|e y', 'tabprevious x|', 'tabprevious g:a', 'tabprevious &l', 'tabprevious x=y', 'tabprevious /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tabNext ', 'tabNext x', 'tabNext x ', 'tabNext x y', 'tabNext! x', 'tabNext +1 x', 'tabNext $H', '1,3tabNext x', 'tabNext x|e y', 'tabNext x|', 'tabNext g:a', 'tabNext &l', 'tabNext x=y', 'tabNext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tabrewind ', 'tabrewind x', 'tabrewind x ', 'tabrewind x y', 'tabrewind! x', 'tabrewind +1 x', 'tabrewind $H', '1,3tabrewind x', 'tabrewind x|e y', 'tabrewind x|', 'tabrewind g:a', 'tabrewind &l', 'tabrewind x=y', 'tabrewind /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tabs ', 'tabs x', 'tabs x ', 'tabs x y', 'tabs! x', 'tabs +1 x', 'tabs $H', '1,3tabs x', 'tabs x|e y', 'tabs x|', 'tabs g:a', 'tabs &l', 'tabs x=y', 'tabs /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tcl ', 'tcl x', 'tcl x ', 'tcl x y', 'tcl! x', 'tcl +1 x', 'tcl $H', '1,3tcl x', 'tcl x|e y', 'tcl x|', 'tcl g:a', 'tcl &l', 'tcl x=y', 'tcl /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tcldo ', 'tcldo x', 'tcldo x ', 'tcldo x y', 'tcldo! x', 'tcldo +1 x', 'tcldo $H', '1,3tcldo x', 'tcldo x|e y', 'tcldo x|', 'tcldo g:a', 'tcldo &l', 'tcldo x=y', 'tcldo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tclfile ', 'tclfile x', 'tclfile x ', 'tclfile x y', 'tclfile! x', 'tclfile +1 x', 'tclfile $H', '1,3tclfile x', 'tclfile x|e y', 'tclfile x|', 'tclfile g:a', 'tclfile &l', 'tclfile x=y', 'tclfile /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['terminal ', 'terminal x', 'terminal x ', 'terminal x y', 'terminal! x', 'terminal +1 x', 'terminal $H', '1,3terminal x', 'terminal x|e y', 'terminal x|', 'terminal g:a', 'terminal &l', 'terminal x=y', 'terminal /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tfirst ', 'tfirst x', 'tfirst x ', 'tfirst x y', 'tfirst! x', 'tfirst +1 x', 'tfirst $H', '1,3tfirst x', 'tfirst x|e y', 'tfirst x|', 'tfirst g:a', 'tfirst &l', 'tfirst x=y', 'tfirst /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['throw ', 'throw x', 'throw x ', 'throw x y', 'throw! x', 'throw +1 x', 'throw $H', '1,3throw x', 'throw x|e y', 'throw x|', 'throw g:a', 'throw &l', 'throw x=y', 'throw /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tjump ', 'tjump x', 'tjump x ', 'tjump x y', 'tjump! x', 'tjump +1 x', 'tjump $H', '1,3tjump x', 'tjump x|e y', 'tjump x|', 'tjump g:a', 'tjump &l', 'tjump x=y', 'tjump /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tlast ', 'tlast x', 'tlast x ', 'tlast x y', 'tlast! x', 'tlast +1 x', 'tlast $H', '1,3tlast x', 'tlast x|e y', 'tlast x|', 'tlast g:a', 'tlast &l', 'tlast x=y', 'tlast /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tmap ', 'tmap x', 'tmap x ', 'tmap x y', 'tmap! x', 'tmap +1 x', 'tmap $H', '1,3tmap x', 'tmap x|e y', 'tmap x|', 'tmap g:a', 'tmap &l', 'tmap x=y', 'tmap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tmapclear ', 'tmapclear x', 'tmapclear x ', 'tmapclear x y', 'tmapclear! x', 'tmapclear +1 x', 'tmapclear $H', '1,3tmapclear x', 'tmapclear x|e y', 'tmapclear x|', 'tmapclear g:a', 'tmapclear &l', 'tmapclear x=y', 'tmapclear /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tnext ', 'tnext x', 'tnext x ', 'tnext x y', 'tnext! x', 'tnext +1 x', 'tnext $H', '1,3tnext x', 'tnext x|e y', 'tnext x|', 'tnext g:a', 'tnext &l', 'tnext x=y', 'tnext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tnoremap ', 'tnoremap x', 'tnoremap x ', 'tnoremap x y', 'tnoremap! x', 'tnoremap +1 x', 'tnoremap $H', '1,3tnoremap x', 'tnoremap x|e y', 'tnoremap x|', 'tnoremap g:a', 'tnoremap &l', 'tnoremap x=y', 'tnoremap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['topleft ', 'topleft x', 'topleft x ', 'topleft x y', 'topleft! x', 'topleft +1 x', 'topleft $H', '1,3topleft x', 'topleft x|e y', 'topleft x|', 'topleft g:a', 'topleft &l', 'topleft x=y', 'topleft /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tprevious ', 'tprevious x', 'tprevious x ', 'tprevious x y', 'tprevious! x', 'tprevious +1 x', 'tprevious $H', '1,3tprevious x', 'tprevious x|e y', 'tprevious x|', 'tprevious g:a', 'tprevious &l', 'tprevious x=y', 'tprevious /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['trewind ', 'trewind x', 'trewind x ', 'trewind x y', 'trewind! x', 'trewind +1 x', 'trewind $H', '1,3trewind x', 'trewind x|e y', 'trewind x|', 'trewind g:a', 'trewind &l', 'trewind x=y', 'trewind /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['trust ', 'trust x', 'trust x ', 'trust x y', 'trust! x', 'trust +1 x', 'trust $H', '1,3trust x', 'trust x|e y', 'trust x|', 'trust g:a', 'trust &l', 'trust x=y', 'trust /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['try ', 'try x', 'try x ', 'try x y', 'try! x', 'try +1 x', 'try $H', '1,3try x', 'try x|e y', 'try x|', 'try g:a', 'try &l', 'try x=y', 'try /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tselect ', 'tselect x', 'tselect x ', 'tselect x y', 'tselect! x', 'tselect +1 x', 'tselect $H', '1,3tselect x', 'tselect x|e y', 'tselect x|', 'tselect g:a', 'tselect &l', 'tselect x=y', 'tselect /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['tunmap ', 'tunmap x', 'tunmap x ', 'tunmap x y', 'tunmap! x', 'tunmap +1 x', 'tunmap $H', '1,3tunmap x', 'tunmap x|e y', 'tunmap x|', 'tunmap g:a', 'tunmap &l', 'tunmap x=y', 'tunmap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['undo ', 'undo x', 'undo x ', 'undo x y', 'undo! x', 'undo +1 x', 'undo $H', '1,3undo x', 'undo x|e y', 'undo x|', 'undo g:a', 'undo &l', 'undo x=y', 'undo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['undojoin ', 'undojoin x', 'undojoin x ', 'undojoin x y', 'undojoin! x', 'undojoin +1 x', 'undojoin $H', '1,3undojoin x', 'undojoin x|e y', 'undojoin x|', 'undojoin g:a', 'undojoin &l', 'undojoin x=y', 'undojoin /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['undolist ', 'undolist x', 'undolist x ', 'undolist x y', 'undolist! x', 'undolist +1 x', 'undolist $H', '1,3undolist x', 'undolist x|e y', 'undolist x|', 'undolist g:a', 'undolist &l', 'undolist x=y', 'undolist /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['unabbreviate ', 'unabbreviate x', 'unabbreviate x ', 'unabbreviate x y', 'unabbreviate! x', 'unabbreviate +1 x', 'unabbreviate $H', '1,3unabbreviate x', 'unabbreviate x|e y', 'unabbreviate x|', 'unabbreviate g:a', 'unabbreviate &l', 'unabbreviate x=y', 'unabbreviate /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['unhide ', 'unhide x', 'unhide x ', 'unhide x y', 'unhide! x', 'unhide +1 x', 'unhide $H', '1,3unhide x', 'unhide x|e y', 'unhide x|', 'unhide g:a', 'unhide &l', 'unhide x=y', 'unhide /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['uniq ', 'uniq x', 'uniq x ', 'uniq x y', 'uniq! x', 'uniq +1 x', 'uniq $H', '1,3uniq x', 'uniq x|e y', 'uniq x|', 'uniq g:a', 'uniq &l', 'uniq x=y', 'uniq /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['unlet ', 'unlet x', 'unlet x ', 'unlet x y', 'unlet! x', 'unlet +1 x', 'unlet $H', '1,3unlet x', 'unlet x|e y', 'unlet x|', 'unlet g:a', 'unlet &l', 'unlet x=y', 'unlet /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['unlockvar ', 'unlockvar x', 'unlockvar x ', 'unlockvar x y', 'unlockvar! x', 'unlockvar +1 x', 'unlockvar $H', '1,3unlockvar x', 'unlockvar x|e y', 'unlockvar x|', 'unlockvar g:a', 'unlockvar &l', 'unlockvar x=y', 'unlockvar /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['unmap ', 'unmap x', 'unmap x ', 'unmap x y', 'unmap! x', 'unmap +1 x', 'unmap $H', '1,3unmap x', 'unmap x|e y', 'unmap x|', 'unmap g:a', 'unmap &l', 'unmap x=y', 'unmap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['unsilent ', 'unsilent x', 'unsilent x ', 'unsilent x y', 'unsilent! x', 'unsilent +1 x', 'unsilent $H', '1,3unsilent x', 'unsilent x|e y', 'unsilent x|', 'unsilent g:a', 'unsilent &l', 'unsilent x=y', 'unsilent /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['update ', 'update x', 'update x ', 'update x y', 'update! x', 'update +1 x', 'update $H', '1,3update x', 'update x|e y', 'update x|', 'update g:a', 'update &l', 'update x=y', 'update /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['uptime ', 'uptime x', 'uptime x ', 'uptime x y', 'uptime! x', 'uptime +1 x', 'uptime $H', '1,3uptime x', 'uptime x|e y', 'uptime x|', 'uptime g:a', 'uptime &l', 'uptime x=y', 'uptime /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['vglobal ', 'vglobal x', 'vglobal x ', 'vglobal x y', 'vglobal! x', 'vglobal +1 x', 'vglobal $H', '1,3vglobal x', 'vglobal x|e y', 'vglobal x|', 'vglobal g:a', 'vglobal &l', 'vglobal x=y', 'vglobal /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['version ', 'version x', 'version x ', 'version x y', 'version! x', 'version +1 x', 'version $H', '1,3version x', 'version x|e y', 'version x|', 'version g:a', 'version &l', 'version x=y', 'version /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['verbose ', 'verbose x', 'verbose x ', 'verbose x y', 'verbose! x', 'verbose +1 x', 'verbose $H', '1,3verbose x', 'verbose x|e y', 'verbose x|', 'verbose g:a', 'verbose &l', 'verbose x=y', 'verbose /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['vertical ', 'vertical x', 'vertical x ', 'vertical x y', 'vertical! x', 'vertical +1 x', 'vertical $H', '1,3vertical x', 'vertical x|e y', 'vertical x|', 'vertical g:a', 'vertical &l', 'vertical x=y', 'vertical /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['visual ', 'visual x', 'visual x ', 'visual x y', 'visual! x', 'visual +1 x', 'visual $H', '1,3visual x', 'visual x|e y', 'visual x|', 'visual g:a', 'visual &l', 'visual x=y', 'visual /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['view ', 'view x', 'view x ', 'view x y', 'view! x', 'view +1 x', 'view $H', '1,3view x', 'view x|e y', 'view x|', 'view g:a', 'view &l', 'view x=y', 'view /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['vimgrep ', 'vimgrep x', 'vimgrep x ', 'vimgrep x y', 'vimgrep! x', 'vimgrep +1 x', 'vimgrep $H', '1,3vimgrep x', 'vimgrep x|e y', 'vimgrep x|', 'vimgrep g:a', 'vimgrep &l', 'vimgrep x=y', 'vimgrep /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['vimgrepadd ', 'vimgrepadd x', 'vimgrepadd x ', 'vimgrepadd x y', 'vimgrepadd! x', 'vimgrepadd +1 x', 'vimgrepadd $H', '1,3vimgrepadd x', 'vimgrepadd x|e y', 'vimgrepadd x|', 'vimgrepadd g:a', 'vimgrepadd &l', 'vimgrepadd x=y', 'vimgrepadd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['viusage ', 'viusage x', 'viusage x ', 'viusage x y', 'viusage! x', 'viusage +1 x', 'viusage $H', '1,3viusage x', 'viusage x|e y', 'viusage x|', 'viusage g:a', 'viusage &l', 'viusage x=y', 'viusage /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['vmap ', 'vmap x', 'vmap x ', 'vmap x y', 'vmap! x', 'vmap +1 x', 'vmap $H', '1,3vmap x', 'vmap x|e y', 'vmap x|', 'vmap g:a', 'vmap &l', 'vmap x=y', 'vmap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['vmapclear ', 'vmapclear x', 'vmapclear x ', 'vmapclear x y', 'vmapclear! x', 'vmapclear +1 x', 'vmapclear $H', '1,3vmapclear x', 'vmapclear x|e y', 'vmapclear x|', 'vmapclear g:a', 'vmapclear &l', 'vmapclear x=y', 'vmapclear /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['vnoremap ', 'vnoremap x', 'vnoremap x ', 'vnoremap x y', 'vnoremap! x', 'vnoremap +1 x', 'vnoremap $H', '1,3vnoremap x', 'vnoremap x|e y', 'vnoremap x|', 'vnoremap g:a', 'vnoremap &l', 'vnoremap x=y', 'vnoremap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['vnew ', 'vnew x', 'vnew x ', 'vnew x y', 'vnew! x', 'vnew +1 x', 'vnew $H', '1,3vnew x', 'vnew x|e y', 'vnew x|', 'vnew g:a', 'vnew &l', 'vnew x=y', 'vnew /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['vsplit ', 'vsplit x', 'vsplit x ', 'vsplit x y', 'vsplit! x', 'vsplit +1 x', 'vsplit $H', '1,3vsplit x', 'vsplit x|e y', 'vsplit x|', 'vsplit g:a', 'vsplit &l', 'vsplit x=y', 'vsplit /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['vunmap ', 'vunmap x', 'vunmap x ', 'vunmap x y', 'vunmap! x', 'vunmap +1 x', 'vunmap $H', '1,3vunmap x', 'vunmap x|e y', 'vunmap x|', 'vunmap g:a', 'vunmap &l', 'vunmap x=y', 'vunmap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['write ', 'write x', 'write x ', 'write x y', 'write! x', 'write +1 x', 'write $H', '1,3write x', 'write x|e y', 'write x|', 'write g:a', 'write &l', 'write x=y', 'write /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['wNext ', 'wNext x', 'wNext x ', 'wNext x y', 'wNext! x', 'wNext +1 x', 'wNext $H', '1,3wNext x', 'wNext x|e y', 'wNext x|', 'wNext g:a', 'wNext &l', 'wNext x=y', 'wNext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['wall ', 'wall x', 'wall x ', 'wall x y', 'wall! x', 'wall +1 x', 'wall $H', '1,3wall x', 'wall x|e y', 'wall x|', 'wall g:a', 'wall &l', 'wall x=y', 'wall /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['while ', 'while x', 'while x ', 'while x y', 'while! x', 'while +1 x', 'while $H', '1,3while x', 'while x|e y', 'while x|', 'while g:a', 'while &l', 'while x=y', 'while /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['winsize ', 'winsize x', 'winsize x ', 'winsize x y', 'winsize! x', 'winsize +1 x', 'winsize $H', '1,3winsize x', 'winsize x|e y', 'winsize x|', 'winsize g:a', 'winsize &l', 'winsize x=y', 'winsize /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['wincmd ', 'wincmd x', 'wincmd x ', 'wincmd x y', 'wincmd! x', 'wincmd +1 x', 'wincmd $H', '1,3wincmd x', 'wincmd x|e y', 'wincmd x|', 'wincmd g:a', 'wincmd &l', 'wincmd x=y', 'wincmd /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['windo ', 'windo x', 'windo x ', 'windo x y', 'windo! x', 'windo +1 x', 'windo $H', '1,3windo x', 'windo x|e y', 'windo x|', 'windo g:a', 'windo &l', 'windo x=y', 'windo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['winpos ', 'winpos x', 'winpos x ', 'winpos x y', 'winpos! x', 'winpos +1 x', 'winpos $H', '1,3winpos x', 'winpos x|e y', 'winpos x|', 'winpos g:a', 'winpos &l', 'winpos x=y', 'winpos /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['wnext ', 'wnext x', 'wnext x ', 'wnext x y', 'wnext! x', 'wnext +1 x', 'wnext $H', '1,3wnext x', 'wnext x|e y', 'wnext x|', 'wnext g:a', 'wnext &l', 'wnext x=y', 'wnext /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['wprevious ', 'wprevious x', 'wprevious x ', 'wprevious x y', 'wprevious! x', 'wprevious +1 x', 'wprevious $H', '1,3wprevious x', 'wprevious x|e y', 'wprevious x|', 'wprevious g:a', 'wprevious &l', 'wprevious x=y', 'wprevious /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['wq ', 'wq x', 'wq x ', 'wq x y', 'wq! x', 'wq +1 x', 'wq $H', '1,3wq x', 'wq x|e y', 'wq x|', 'wq g:a', 'wq &l', 'wq x=y', 'wq /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['wqall ', 'wqall x', 'wqall x ', 'wqall x y', 'wqall! x', 'wqall +1 x', 'wqall $H', '1,3wqall x', 'wqall x|e y', 'wqall x|', 'wqall g:a', 'wqall &l', 'wqall x=y', 'wqall /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['wshada ', 'wshada x', 'wshada x ', 'wshada x y', 'wshada! x', 'wshada +1 x', 'wshada $H', '1,3wshada x', 'wshada x|e y', 'wshada x|', 'wshada g:a', 'wshada &l', 'wshada x=y', 'wshada /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['wundo ', 'wundo x', 'wundo x ', 'wundo x y', 'wundo! x', 'wundo +1 x', 'wundo $H', '1,3wundo x', 'wundo x|e y', 'wundo x|', 'wundo g:a', 'wundo &l', 'wundo x=y', 'wundo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['wviminfo ', 'wviminfo x', 'wviminfo x ', 'wviminfo x y', 'wviminfo! x', 'wviminfo +1 x', 'wviminfo $H', '1,3wviminfo x', 'wviminfo x|e y', 'wviminfo x|', 'wviminfo g:a', 'wviminfo &l', 'wviminfo x=y', 'wviminfo /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['xit ', 'xit x', 'xit x ', 'xit x y', 'xit! x', 'xit +1 x', 'xit $H', '1,3xit x', 'xit x|e y', 'xit x|', 'xit g:a', 'xit &l', 'xit x=y', 'xit /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['xall ', 'xall x', 'xall x ', 'xall x y', 'xall! x', 'xall +1 x', 'xall $H', '1,3xall x', 'xall x|e y', 'xall x|', 'xall g:a', 'xall &l', 'xall x=y', 'xall /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['xmap ', 'xmap x', 'xmap x ', 'xmap x y', 'xmap! x', 'xmap +1 x', 'xmap $H', '1,3xmap x', 'xmap x|e y', 'xmap x|', 'xmap g:a', 'xmap &l', 'xmap x=y', 'xmap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['xmapclear ', 'xmapclear x', 'xmapclear x ', 'xmapclear x y', 'xmapclear! x', 'xmapclear +1 x', 'xmapclear $H', '1,3xmapclear x', 'xmapclear x|e y', 'xmapclear x|', 'xmapclear g:a', 'xmapclear &l', 'xmapclear x=y', 'xmapclear /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['xnoremap ', 'xnoremap x', 'xnoremap x ', 'xnoremap x y', 'xnoremap! x', 'xnoremap +1 x', 'xnoremap $H', '1,3xnoremap x', 'xnoremap x|e y', 'xnoremap x|', 'xnoremap g:a', 'xnoremap &l', 'xnoremap x=y', 'xnoremap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['xunmap ', 'xunmap x', 'xunmap x ', 'xunmap x y', 'xunmap! x', 'xunmap +1 x', 'xunmap $H', '1,3xunmap x', 'xunmap x|e y', 'xunmap x|', 'xunmap g:a', 'xunmap &l', 'xunmap x=y', 'xunmap /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['yank ', 'yank x', 'yank x ', 'yank x y', 'yank! x', 'yank +1 x', 'yank $H', '1,3yank x', 'yank x|e y', 'yank x|', 'yank g:a', 'yank &l', 'yank x=y', 'yank /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['z ', 'z x', 'z x ', 'z x y', 'z! x', 'z +1 x', 'z $H', '1,3z x', 'z x|e y', 'z x|', 'z g:a', 'z &l', 'z x=y', 'z /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['! ', '! x', '! x ', '! x y', '!! x', '! +1 x', '! $H', '1,3! x', '! x|e y', '! x|', '! g:a', '! &l', '! x=y', '! /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['# ', '# x', '# x ', '# x y', '#! x', '# +1 x', '# $H', '1,3# x', '# x|e y', '# x|', '# g:a', '# &l', '# x=y', '# /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['& ', '& x', '& x ', '& x y', '&! x', '& +1 x', '& $H', '1,3& x', '& x|e y', '& x|', '& g:a', '& &l', '& x=y', '& /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['< ', '< x', '< x ', '< x y', '<! x', '< +1 x', '< $H', '1,3< x', '< x|e y', '< x|', '< g:a', '< &l', '< x=y', '< /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['= ', '= x', '= x ', '= x y', '=! x', '= +1 x', '= $H', '1,3= x', '= x|e y', '= x|', '= g:a', '= &l', '= x=y', '= /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['> ', '> x', '> x ', '> x y', '>! x', '> +1 x', '> $H', '1,3> x', '> x|e y', '> x|', '> g:a', '> &l', '> x=y', '> /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['@ ', '@ x', '@ x ', '@ x y', '@! x', '@ +1 x', '@ $H', '1,3@ x', '@ x|e y', '@ x|', '@ g:a', '@ &l', '@ x=y', '@ /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['~ ', '~ x', '~ x ', '~ x y', '~! x', '~ +1 x', '~ $H', '1,3~ x', '~ x|e y', '~ x|', '~ g:a', '~ &l', '~ x=y', '~ /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['Next ', 'Next x', 'Next x ', 'Next x y', 'Next! x', 'Next +1 x', 'Next $H', '1,3Next x', 'Next x|e y', 'Next x|', 'Next g:a', 'Next &l', 'Next x=y', 'Next /x/ e']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
"---
let g:r = []
function! Cap()
  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])
  return ''
endfunction
cnoremap <expr> <F2> Cap()
for l in ['', 'e', 'e foo', 'ec ''a', 'ec "a', 'ec a|ec b', 'set ft=', 'set ts=', 'set sw=4 ts=8 ', 'let g:x = ', 'let &l', 'if ', 'redir @', 'w >> x', 'r !l', '!ls x', 'hi Normal guifg=', 'sign define x texthl=Err', 'au BufRead,Bu', 'h ab', 'b x', 'e ~/', 'e $HO', 'e a\ b', 'filet ', 'filetype plugin ', 'filetype indent ', 'filetype plugin indent ', 'filetype indent plugin o', 'filetype  plugin  ', 'filetype plugin', 'filetype pluginx ', 'filetype detect ']
  silent call feedkeys(':' . l . "\<F2>\<Esc>", 'tx')
endfor
for r in g:r
  echo string(r)
endfor
