" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,w,b,u,t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,w^2
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=w,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=b,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=u,b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,b,u,U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=w,b,u,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,w^2
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,w^2
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=u,b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=b,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=w,b,u,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b,u,U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,w,b,u,t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=b,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,b,u,U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=k,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=k,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=.,w,b,u,t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,w,b,u,t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,b,u,U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=w,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=.,w,b,u,t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
set cpt=U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
set cpt=t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=b,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=w,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=w,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=.,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=.,w,b,u,t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.,w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.,w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.,w^2
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=.,w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=w,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=w,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,w,b,u,t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=.,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.,w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=.,w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=u,b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,b,u,U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.,w^2
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=b,u
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=b,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.,w^2
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=t
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=u,b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=.,u
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=b,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=k,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=w,b,u,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic scs
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=.,b,u,U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)
execute 'badd' g:f
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic inf
set cpt=U
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
let g:g = 'f2.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
call writefile(['alder alpine', 'alpha'], g:g)
execute 'badd' g:f
execute 'badd' g:g
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=U
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=.,w
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'Al'])
hide enew
call setline(1, ['ALPINE Alps alfa', 'AL'])
buffer 1
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=.,b,u,U
set hidden
call setline(1, ['alpha beta alp', 'al'])
vsplit
enew
call setline(1, ['alpine alps alfa', 'also all'])
split
enew
call setline(1, ['alder', 'alphabet'])
wincmd t
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=.,w
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['alpine alps alfa', 'also all'])
hide enew
call setline(1, ['alder', 'alphabet'])
buffer 1
normal! G$
call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.,b
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
hide enew
call setline(1, ['al-pine al-so', 'alder'])
setlocal iskeyword+=-
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noinsert
set cpt=w
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=b
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set ic
set cpt=u
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.,b
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.
set hidden
call setline(1, ['alpha beta alp', 'al'])
enew
call setline(1, ['alpine unlisted'])
setlocal nobuflisted
buffer 1
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=noselect
set cpt=w,b,u,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=longest
set cpt=b,.
set hidden
call setline(1, ['日本語 abc', '日'])
hide enew
call setline(1, ['日本テスト 日本語です'])
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode | set cot=menuone
set cpt=.,w,b,u,t
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine file', 'also fileall'], g:f)
execute 'badd' g:f
hide enew
call setline(1, ['alder hidden', 'alsoho'])
split
enew
call setline(1, ['alfa window'])
wincmd p
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cpt=w,.
set hidden
call setline(1, ['alpha beta alp', 'al'])
let g:f = 'f1.txt'
call writefile(['alpine alps', 'also all alfa'], g:f)
execute 'edit' g:f
bunload
buffer 1
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
