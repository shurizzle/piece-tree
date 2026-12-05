autocmd FileType * echo 'ft' expand('<amatch>') expand('<afile>') expand('<abuf>') &ft
set ft=c
set ft=c
setlocal ft=
set ts=5 ft=x sw=2
let &ft = 'y'
let &l:ft = 'z'
setglobal ft=g
echo &ft
"---
autocmd FileType c setlocal ft=cpp
autocmd FileType cpp echo 'cpp'
set ft=c
echo &ft
"---
autocmd FileType * echo 'ft' &ft
setfiletype one
setfiletype two
autocmd FileType * setfiletype three
set ft=four
echo &ft
setfiletype FALLBACK five
echo &ft
"---
autocmd FileType * echo 'nested ft' expand('<amatch>') | if &ft == 'a' | set ft=b | endif
set ft=a
echo &ft
