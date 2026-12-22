for l in ['au BufR', 'autocmd! BufR', 'silent au BufR', 'g/x/ au BufR', 'doautocmd BufR', 'doautoall BufR', 'verbose au BufR', '1,3au BufR', 'e | au BufR', 'au Buf', 'au User', 'au * Buf']
  echo string(l) getcompletion(l, 'cmdline')
endfor
"---
augroup Foo
augroup END
for l in ['au F', 'au! F', 'silent au F', 'augroup F', 'doautocmd F', 'doautocmd Foo B', 'au Foo BufR', 'au Foo BufRead *.c e']
  echo string(l) index(getcompletion(l, 'cmdline'), 'Foo') >= 0 len(getcompletion(l, 'cmdline')) > 0
endfor
"---
for [l, w] in [['ech', 'echo'], ['silent ech', 'echo'], ['sil! ech', 'echo'], ['vertical ech', 'echo'], ['verbose ech', 'echo'], ['1,3ech', 'echo'], ['e | ech', 'echo'], ['g/x/ech', 'echo'], ['g/x/ g/y/ ech', 'echo'], ['filter /x/ ech', 'echo'], ['filter x ech', 'echo'], ['keepjumps ech', 'echo'], ['au BufRead * ech', 'echo'], ['au BufRead * silent ech', 'echo'], ['command Foo ech', 'echo'], ['command -nargs=1 Foo ech', 'echo'], ['windo ech', 'echo'], ['argdo ech', 'echo'], ['tab ech', 'echo'], ['topleft ech', 'echo'], ['bufdo ech', 'echo'], ['e +ech', 'echo'], ['e ++ech', 'echo']]
  echo string(l) index(getcompletion(l, 'cmdline'), w) >= 0
endfor
"---
call writefile([], 'aa')
call writefile([], 'ab.txt')
call writefile([], 'b1')
call mkdir('dd')
for l in ['e a', 'silent e a', 'vertical e a', 'e|e a', 'e | e a', 'filter /x/ e a', 'au BufRead * e a', 'g/x/ e a', 'g/x/e a', '1,3w a', 'w >> a', 'e +1 a', 'e ++ff=dos a', 'tabnew a', 'sp a', 'r a', 'e d', 'cd d', 'cd a', 'lcd d', 'e ./a', 'e ./d', 'e dd/', 'e a b', 'e a\ b', 'e \ ', 'sav a', 'new a', 'edit! a', 'keepalt e a', 'noautocmd e a']
  echo string(l) getcompletion(l, 'cmdline')
endfor
"---
command -nargs=* -complete=file CF echo 1
command -nargs=* -complete=buffer CB echo 1
command -nargs=* -complete=command CM echo 1
command -nargs=* -complete=option CO echo 1
command -nargs=* -complete=highlight CH echo 1
command -nargs=* -complete=event CE echo 1
command -nargs=* -complete=augroup CG echo 1
call writefile([], 'aa')
badd aa
for l in ['CF a', 'silent CF a', 'CF x a', 'CB a', 'CM e ech', 'CH Nor', 'CE BufR', 'CG nv', 'CF a|e a', 'CF a | e a']
  echo string(l) getcompletion(l, 'cmdline')[:5]
endfor
for l in ['CO nu', 'CM ech', 'silent CM ech', 'CH Nor']
  echo string(l) len(getcompletion(l, 'cmdline')) > 0
endfor
"---
for [l, w] in [['set nu', 'number'], ['setl nu', 'number'], ['silent set nu', 'number'], ['let &nu', 'number'], ['echo &nu', 'number'], ['hi Nor', 'Normal'], ['silent hi Nor', 'Normal'], ['hi link Nor', 'Normal'], ['hi link A Nor', 'Normal'], ['hi default link A Nor', 'Normal'], ['match Nor', 'Normal'], ['echohl Nor', 'Normal'], ['colorscheme def', 'default'], ['colo def', 'default'], ['silent colo def', 'default'], ['sign define Foo texthl=Nor', 'Normal'], ['sign define Foo linehl=Nor', 'Normal'], ['set ft=ru', 'rust'], ['set bg=d', 'dark'], ['set ff=u', 'unix'], ['silent set bg=d', 'dark'], ['silent set ft=ru', 'rust'], ['1,3 set ff=u', 'unix'], ['silent hi link A Nor', 'Normal'], ['silent colo def', 'default'], ['e | set bg=d', 'dark'], ['vertical set ff=u', 'unix']]
  echo string(l) index(getcompletion(l, 'cmdline'), w) >= 0
endfor
"---
call writefile([], 'x1')
call writefile([], 'x2')
badd x1
badd x2
for l in ['b x', 'sb x', 'silent b x', 'bd x', 'bw x', 'b x1 x', 'buffer x', 'bufdo b x', 'e|b x', 'vert sb x', 'sbuffer x', 'bunload x', 'diffget x', 'pbuffer x']
  echo string(l) len(getcompletion(l, 'cmdline')) getcompletion(l, 'cmdline')[:1]
endfor
"---
for l in ['let g:', 'let x = g:', 'echo g:', 'echo v:ver', 'echo $HO', 'let $HO', 'unlet g:', 'call str', 'call strl', 'call Foo', 'silent call str', 'echo str', 'if str', 'let &l', 'echo &l:', 'set shell=/b', 'map <buffer> a', 'abbreviate a', 'history ', 'messages ', 'syntax ', 'filetype ', 'sign ', 'sign define ', 'sign place ']
  echo string(l) len(getcompletion(l, 'cmdline')) > 0
endfor
"---
set ts=4 sw=2 so=3 bg=light
for l in ['set ts=', 'set ts+=', 'set ts-=', 'set ts^=', 'set ts:', 'setl sw=', 'setg so=', 'set ts=4 sw=', 'set sw=2 ts=', 'silent set ts=', '1,3 set so=', 'set bg=', 'set ts=4', 'set so=', 'set nu=', 'set ff=', 'set shell=/bin/x\ y', 'let &ts=4']
  echo string(l) getcompletion(l, 'cmdline')[:3]
endfor
set shell=/bin/a\ b
set wildignore=a\ b,c,d
for l in ['set shell=', 'set wildignore=', 'set wildignore+=', 'setl wildignore=', 'set wildignore=a']
  echo string(l) getcompletion(l, 'cmdline')
endfor
"---
for l in ['set wim=full,l', 'set wim=lo', 'set wop=pu', 'set wop=pum,', 'set cpo=aB', 'set cpo=a,', 'set shm=tT', 'set shm=t', 'set ww=b,s,', 'set ww=b,', 'set ww=x', 'set bs=in', 'set bs=indent,', 'set fdo=all,', 'set mouse=an', 'set mouse=n', 'set mouse=a,', 'set fo=tq', 'set fo=x', 'set fo=tcqj,', 'set bg=l', 'set bg=x', 'set ff=d', 'set sel=in', 'set scl=y', 'set fdc=a', 'set mousem=p', 'set jop=s', 'set vop=cu', 'setg ww=b,', '1,3 set bs=in', 'set ts=4 bs=in', 'set icm=s', 'set ead=h', 'set bh=h', 'set fdm=m', 'set mousescroll=v', 'set sloc=l']
  echo string(l) getcompletion(l, 'cmdline')
endfor
"---
for l in ['filetype ', 'filet ', 'filetype plugin ', 'filetype indent ', 'filetype plugin indent ', 'filetype indent plugin o', 'filetype  plugin  i', 'filetype plugin', 'filetype pluginx ', 'filetype detect ', 'filetype o']
  echo string(l) getcompletion(l, 'cmdline')
endfor
