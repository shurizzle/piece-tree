" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noselect
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Ax\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N> x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>ob\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'baz '])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', ''])
normal! G
silent call feedkeys("i\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'xfo'])
normal! G0l
silent call feedkeys("a\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz'])
normal! G0
silent call feedkeys("ill\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz'])
normal! G0
silent call feedkeys("3Aza\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz'])
normal! G0
silent call feedkeys("Afo\<C-N>\<Esc>j.", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz', 'fo'])
normal! G0
silent call feedkeys("A\<C-N>\<Esc>ku", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'baz '])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', ''])
normal! G
silent call feedkeys("i\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'xfo'])
normal! G0l
silent call feedkeys("a\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz'])
normal! G0
silent call feedkeys("ill\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz'])
normal! G0
silent call feedkeys("3Aza\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz'])
normal! G0
silent call feedkeys("Afo\<C-P>\<Esc>j.", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz', 'fo'])
normal! G0
silent call feedkeys("A\<C-P>\<Esc>ku", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'baz '])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', ''])
normal! G
silent call feedkeys("i\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'xfo'])
normal! G0l
silent call feedkeys("a\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz'])
normal! G0
silent call feedkeys("ill\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz'])
normal! G0
silent call feedkeys("3Aza\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz'])
normal! G0
silent call feedkeys("Afo\<C-N>\<C-N>\<Esc>j.", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz', 'fo'])
normal! G0
silent call feedkeys("A\<C-N>\<C-N>\<Esc>ku", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'baz '])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', ''])
normal! G
silent call feedkeys("i\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'xfo'])
normal! G0l
silent call feedkeys("a\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz'])
normal! G0
silent call feedkeys("ill\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz'])
normal! G0
silent call feedkeys("3Aza\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz'])
normal! G0
silent call feedkeys("Afo\<C-P>\<C-P>\<Esc>j.", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz', 'fo'])
normal! G0
silent call feedkeys("A\<C-P>\<C-P>\<Esc>ku", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'baz '])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', ''])
normal! G
silent call feedkeys("i\<C-N>\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'xfo'])
normal! G0l
silent call feedkeys("a\<C-N>\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz'])
normal! G0
silent call feedkeys("ill\<C-N>\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz'])
normal! G0
silent call feedkeys("3Aza\<C-N>\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz'])
normal! G0
silent call feedkeys("Afo\<C-N>\<C-P>\<C-N>\<Esc>j.", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
call setline(1, ['foo bar', 'fo baz', 'fo'])
normal! G0
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<Esc>ku", 'xt')
echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<CR>\<C-N>\<C-N>\<C-L>a\<C-Y>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Ao\<C-Y>\<C-L>o\<C-L>o\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Aa\<C-N>\<C-N>o\<C-Y>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Aa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A o\<C-Y>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-E> -\<C-E>o\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Aab\<C-L>\<C-P>o\<C-Y>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Aoo\<C-Y>oafa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<CR>\<BS>o\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-E>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<BS> o\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-Y>\<C-N>a-F\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<BS>\<C-P>\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-E>\<C-P>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A faba\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A \<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A F\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Aof-f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<C-P>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("AF\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Aa \<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("AFF aa\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Af-\<C-P>\<C-N>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("AF\<C-Y>f\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Aab\<C-Y>\<BS>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("AFaabFf\<BS>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A \<C-Y> ff\<CR>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Af\<BS>o\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<BS>\<C-E>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>o\<C-P>\<C-E>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Ao\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A-oF\<C-L>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-P>fabaaa\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("AFao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Aoo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Ao \<C-P>\<C-E>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Ao-f\<C-P>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Aab\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Ao\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<CR>o\<C-P> \<C-L>ab\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Aff-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<CR>F\<CR> o\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("AF-oab\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A \<BS>\<CR>a\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-L>\<C-Y>\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A-\<C-L>\<BS>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<BS>\<C-E>Fa\<C-E>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-N>aF\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>abff\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-E>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A \<C-Y>f\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<BS>-f\<C-E>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("AF\<C-L>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<BS>\<C-L>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-Y>fff\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<BS>ab\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("AF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<BS>-fabo\<CR>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Aab\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A \<C-P>\<BS>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<CR>\<C-Y>\<C-L>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A-\<C-E>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-E>- \<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Ao\<C-Y>f\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Aab\<BS>f\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-P>f\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>-\<BS>\<C-P>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-L>\<C-P>\<C-N>f\<C-L>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-N>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("AFab\<C-P>o\<BS>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<BS>-fFo\<C-P>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Aa\<BS> \<CR>aab\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-Y>o\<CR>a\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A \<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A-a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<BS>ffa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>-ab ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<CR>F\<C-P>a\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("AFf a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<BS>  f\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<CR>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-L>aa-ab\<CR>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("AF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Aa\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-L> \<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A-\<C-N>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-P>\<C-L> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<CR>a\<CR>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Aab\<C-Y>\<BS>\<BS>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<BS>\<C-Y>\<C-P>\<C-P>-\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-E>fa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Aab\<C-L> \<CR>-\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("AF\<C-Y>o\<BS>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<BS>o\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Ao\<BS>\<C-E>o\<C-L>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A-\<C-E>ab\<CR>\<BS>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A-\<C-N>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-L>\<C-N>\<C-E>ab\<C-E>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A-\<C-Y>\<BS>o\<C-P>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("AabaF\<C-N>a-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A-f\<C-L>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("AoabF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A o\<C-E> \<CR>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("AF-ab\<C-L>\<C-Y>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Ao\<CR>afo\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<BS> \<BS>F\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("AF-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-P>F\<C-N>\<C-P>ab\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Aabab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-P>ooo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-P>abf--a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Aa \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N> a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Af  f\<CR>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<CR>F\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Aabab\<C-P>\<CR>aba\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Af\<C-N>\<C-N> \<C-Y>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<BS>\<C-Y>\<CR> ab\<C-L>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("AaboF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("AfF\<C-L>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A \<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Aoaa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<BS>\<C-E>-o\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("AfFf\<CR>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A \<C-L>\<BS>abab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("AF \<BS>\<C-Y>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<CR>o\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("AFo\<C-L>oaa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Aab\<CR>\<BS>F\<BS>oF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A \<BS>o o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-E>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("AFa\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-E>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Aabf\<C-E>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Aa\<C-Y>\<C-N>\<BS>a\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("AF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("AF\<CR>\<CR>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Ao-F-f-F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A-\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-E> a-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Aof\<C-E>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Aaab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>ab\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Aab\<BS>- f\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>a\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Afo\<C-L> \<C-P>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("AoF\<C-Y>\<C-L>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A \<C-L> \<C-E>F\<C-Y>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-L>f\<C-P>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-N>aa\<C-E>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-E>-F-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-P>oa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Aof\<C-E>\<C-Y>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>ff-o\<C-Y>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Aab\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Aababfab\<C-E>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A-\<BS>fab\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("AoaF\<C-E>-a\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-N>fFf\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A-a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-E>\<CR>-\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Aaab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<BS>\<C-L>ab -\<CR>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-P>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<CR>\<BS>abo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A f\<BS>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<BS>\<CR>F\<CR>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Af-abao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-L>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A-\<C-P>\<C-L>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Aab\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>\<C-Y>\<BS>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<BS>\<C-L>\<CR>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Aab \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-Y>-aab\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A-\<C-P>\<BS>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<CR>\<C-N>-F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<BS>\<C-N>oF\<C-E>-\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A-  \<C-Y>f\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-E> \<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Aab\<C-Y>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Aab\<C-L> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Af\<C-P> o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<BS>\<CR>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-L>\<CR>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<CR>f-\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<CR>\<C-E>\<CR>\<BS>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<CR>-\<C-P>o\<C-N>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Af\<BS>\<C-P>-\<BS>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>-\<C-N> abab\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("AFaaba\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-E>\<CR>F\<C-E>\<C-Y>\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<CR>-\<BS>\<C-Y>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<BS>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<BS>\<C-Y>\<C-N>aF\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("AF\<BS>\<C-N> fF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<BS>Ff\<C-P>a-\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A-a\<C-N>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<CR>\<C-P>\<C-E>aaF\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-Y>\<CR>\<C-N>  \<CR>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<BS>\<BS>f\<C-P> -\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-E>\<C-Y>\<C-E>ff\<C-Y>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A aa\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Aab\<CR> ab\<CR>F\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Aa\<CR>\<C-E>o\<C-E>\<C-E>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Aof\<C-Y>aF\<C-N> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<BS>\<CR>abf\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Aab\<BS>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Aabff\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-Y> \<C-L>\<C-P>\<C-L>\<C-L>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Aff\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<CR>\<C-N>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Aoa\<CR>f\<C-N>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-P>\<C-L>f f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<CR>\<C-L>aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-L>\<CR>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A \<CR>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-L>ab\<BS>o\<C-N>\<C-Y> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-Y>f\<C-P>\<BS> \<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-L>\<CR>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Aabab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<CR>oafa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Af\<CR>ab\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N> o\<BS>\<C-E>\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A abF\<C-Y>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A-\<C-E>\<C-P>F\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Ao-\<C-P>-\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Aab\<BS> o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-N>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>ab\<C-N>af\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A-f\<C-Y>\<C-N>\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<CR>\<CR>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-E>\<C-P> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-Y>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>Fof\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Af\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>-\<C-P>\<C-Y>  ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("AoF\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-L>\<BS>\<C-Y>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-E>o\<BS>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Aa f\<BS>a\<C-Y>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-P>\<BS>\<C-L>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Ao\<C-L>\<C-Y>aba\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A \<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A-\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A \<C-L>\<BS>\<C-Y>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Aa\<BS> \<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<CR>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("AoF\<BS>o\<CR>\<C-P>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-Y>fa\<BS>o\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A-fo\<CR>ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("AF\<C-L>\<C-E>abF\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<C-E>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A-ao\<BS>\<CR>ab \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A \<CR>\<CR>ab\<C-N> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P> Fo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Aab\<C-E>\<CR>f\<C-N>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-Y>\<C-L>\<C-N>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<BS>\<BS>\<C-P>aa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Aoa\<C-N>ab\<CR>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("AoF\<C-Y>\<C-P> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<CR>\<C-L>fa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Aoabo\<BS>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-E>\<BS>ab\<C-N>-\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Aab\<CR>\<C-L>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A \<C-E>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Aab\<CR>f \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N> \<C-L>\<BS>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-E>--\<C-N> \<C-P>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-E>o\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<BS>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A-\<C-N>f\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<CR>a-\<CR>a-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A-\<BS>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Aa\<C-P>\<C-Y>\<CR>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<CR>aao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-L>aab\<C-Y>\<CR>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-E>o\<C-L>F \<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-Y>\<C-Y>aba\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Ao\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-E>\<C-N> \<BS>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A \<C-Y>aao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<C-L>\<C-P>\<CR>ab \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A Ff\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("AF\<BS>\<C-E> - \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<CR>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-L>\<C-P>FabFf\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("AF-F\<BS>\<C-E>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Af\<C-L>\<CR>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<BS>\<C-E>abfa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("AaF a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-L>\<CR>\<C-E>- \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Aab\<C-Y>\<C-E>\<C-Y>a\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<BS>\<C-E>\<CR>\<C-E>\<CR>o\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<CR>abo o\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<CR>\<C-Y>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-L>\<CR>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("AF-\<C-E>\<C-E>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A- \<C-Y>\<C-N>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A-\<C-L>\<CR>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-E>\<C-Y>f\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-L>Fab\<C-P>\<BS> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Aab\<C-L>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Aaab\<C-L>o\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("AF\<C-N>F\<C-E>\<C-N>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("AF\<C-L>\<C-N>a\<C-E>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-Y>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Aab-\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Ao\<C-E>\<CR>\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-L>\<C-P>\<C-N>\<C-P>\<C-P>\<BS>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<CR>\<C-E>ff\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<BS>Fo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<CR>\<C-P> o\<C-Y>\<CR>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-E>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<CR>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<CR>a\<C-Y>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A-F\<CR>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("AF\<C-Y>\<C-N>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<BS> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Aa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-P> \<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A-\<C-P>\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-E>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Ao\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("AF\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-L>abf\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-Y>abff\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A oF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<CR>oa\<C-Y>\<C-L>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A-\<BS>Fa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A \<C-L>o\<C-E>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Aabf\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<C-L>abaF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-N>-F\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<BS>fabo o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Afao\<C-P>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Aa\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A \<C-E>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A-abab\<BS>a\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Af-F \<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-Y>oab\<C-E> -\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>a\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A-\<C-N>\<C-E>\<C-N>\<CR>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Aa\<BS>\<C-E>F\<C-N>\<C-L>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<CR>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("AF\<C-L>a\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A \<C-N>\<C-P>abf\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-N>ab\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Af\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A F\<C-P>\<C-E>FF\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Aoa\<C-L>\<C-P> \<C-E>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("AFFabab-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-N>-Fo\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Af\<BS>\<C-Y>fo\<C-N>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<BS>\<C-L>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-L>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A  \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A-a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("AF\<C-Y>-\<C-Y>oF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("AF\<C-Y>\<BS>- \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("AF\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A -\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Af\<BS>--\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Aabf\<C-E>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Aa\<C-N> \<C-Y>o\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Ao\<C-P>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<CR> a\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>FF \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-P>-\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Af\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-P>-a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A-Fa-o\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<BS>a \<BS>-\<C-L>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Af\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("AF\<CR> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Aab  o \<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Aabao\<C-N>\<C-N>\<C-P>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("AF\<C-E>\<C-N>o\<C-Y>\<C-E>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<CR>\<CR>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Ao\<BS>\<BS>\<C-Y>-\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-Y>\<C-Y>ooF \<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Aababf\<C-L>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-E> \<C-P>\<C-Y>\<C-N>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-E>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<CR>- \<CR>o\<C-Y>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-Y>\<C-E>\<C-L>-ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<CR>\<C-P>ff\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<CR>-a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A \<C-Y>--\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A \<C-L>-\<C-N>aboo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("AF\<C-P>\<BS>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<CR>\<C-E> \<C-L>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Aa\<C-P>o\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>oababa-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A-aF\<C-Y>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-L>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-L>\<CR>\<CR>\<C-P>ab\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-Y>\<BS>ab\<C-L>\<C-L>\<C-L>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("AF\<C-L>\<C-P>\<C-Y>ab-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Ao\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>o\<C-N> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<CR>o\<C-Y>a\<C-P>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("AF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("AFab \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A-\<C-N>aba\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-L> F\<C-Y>\<C-N>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<CR>\<C-P>\<C-N>-oa \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>ab\<CR>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Aa\<BS>\<BS>\<C-L>aab-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<BS>\<CR>a\<C-L>Fff\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-L>\<C-Y>ab\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A--\<CR>\<C-E>ab\<C-Y>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-E>oab\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A \<C-L>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<CR>\<C-N>o\<BS>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A \<CR>\<C-Y>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Ao\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<BS>a\<C-E>a\<C-P>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<CR>\<C-L>\<CR>\<BS>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>abof\<C-E>-\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Afaf\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Af\<BS>-\<C-P>af \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Aab-o ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A \<C-N>F \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-Y>\<C-L> ofo \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-Y>\<C-E>\<CR>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<BS>aFa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-L>- \<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<BS>a\<CR> \<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-E>Fab\<C-P>ab\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Aa\<C-L>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("AaoF\<C-N>o\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<CR>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A F\<BS>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>- \<C-N>o \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>-\<C-Y>\<C-E>\<CR>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-N>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Af\<C-Y>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Aab\<C-N>\<C-N> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A \<BS>\<C-P>\<C-N>\<BS>o\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-P> ab \<C-E> \<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-L>\<BS>-\<CR>\<CR> o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("AabF\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A-a-f\<C-L>F\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-L>\<C-L>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Aff \<BS>-o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-L>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A F\<BS>\<BS>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<BS>\<C-L>\<C-N> fFo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Ao- f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("AF\<C-N>\<C-P>f-\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-N>o\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A--abo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Aa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Ao \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-E>-aa\<C-Y>o\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Aababfa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Aaa\<C-P> \<C-N>\<C-Y>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A-\<CR>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-N>foabF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Afab\<C-Y>\<BS>\<C-E>ab\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Af\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("AF \<C-P>f\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-E> -\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A \<C-N>\<CR>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("AF\<C-N>\<C-N>\<BS>\<C-L>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("AF\<C-P>F\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-L>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A-\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-L>\<C-L>\<C-P>\<C-L> ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Aoabo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("AF\<BS>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Aa\<C-N> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-Y>\<C-L>a\<C-L> F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("AFa\<C-E>\<C-E> \<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-E>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<BS>-\<C-N>o\<CR>\<C-L>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-E>oabo-\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Af\<C-N>F\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A--\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-Y>\<CR>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Aab\<C-Y>\<C-L> \<CR>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A-fFab\<C-E> F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Aa\<CR>--ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Af\<C-L>-o\<CR>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-Y>abF \<C-L>\<CR>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-P>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Ao\<C-L>\<BS>ab \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<BS>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A-ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Aabab\<C-E>\<C-P>\<C-E>\<BS>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-L>\<C-L>a\<C-Y>-\<C-P>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("AF\<C-P>\<C-Y>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<BS>f\<C-L>\<BS>\<C-N>-\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A-o\<CR> \<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Aa\<C-N>\<C-L>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Aa aoa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A-\<C-Y>ab\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Aa\<CR>f \<C-N>F\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("AF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-E>-\<CR>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-E>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("AoabF\<CR> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-Y>\<C-E>\<C-E>\<C-L>\<C-E>\<C-Y>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-Y>Fab\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-L>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("AFo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Af\<C-E>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P>\<C-Y>\<C-P>abfo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A \<C-Y>ab\<C-N>\<C-L>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<CR>\<BS>\<C-E>ab\<C-N>ab-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Ao\<C-L>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-L>a\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A-aba\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-E>-\<C-N>aa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Af\<C-E>ab\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<BS>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A \<C-Y>-\<C-Y>F\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A o\<C-Y>F\<C-L>-\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Aab \<C-N>ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("AoFo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-Y>\<C-E>F\<C-Y>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-E>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-Y>\<BS>\<C-N>F\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-Y>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("AFafo\<C-L>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("AFo\<C-L>\<C-P>\<C-Y>\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("AaF\<C-Y>-\<C-E>\<BS>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Aoab\<CR>f F\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Aa \<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A-o\<C-E>\<C-N> \<C-E>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A-\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-Y>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A -\<C-E>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>-o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-P>a\<C-Y> \<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-P>o\<C-Y>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-L>f\<C-P>o\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Afabo\<CR>a\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Aa\<C-N>\<BS>  \<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("AF \<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Aaf\<C-P>F\<C-L>\<C-Y>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Af\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-Y>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-E>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("AF-F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A-\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A-abab\<C-Y>a\<BS>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-L>\<C-P> \<C-Y>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-L>a o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Ao\<BS>oFab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("AffF\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Ao\<C-P>f\<BS>\<BS>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-E>\<CR>\<C-L>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Aoo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-L>Fab\<C-N>abo\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("AF\<BS>aba \<C-P>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<BS>\<C-N> \<C-E>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Af\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-L>-\<BS>\<BS>f \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Aoo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>f\<C-Y>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-P>f\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Aab-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Af\<C-E>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<CR>\<BS>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("AF\<C-Y>\<BS>aabFa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Aabff-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-E>ab-f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<CR>\<C-L>--\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Aafababooo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Ao\<C-Y>\<CR>-F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Af\<C-E>f--f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-E>\<C-P>o-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A -\<CR>ab\<C-E>fa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<CR>\<C-N>\<C-P>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<CR>a\<C-Y>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-P> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<CR>\<C-N>a \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("AF\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Afo\<C-P>o-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Aab\<BS>\<C-E>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<BS>o \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-Y> \<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Aabab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>ab\<BS>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Af-aF \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("AFabf\<C-L>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Aa-\<C-E>\<C-P>\<C-L>\<CR> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A a-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-E>\<C-L>f-\<C-N>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("AF\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-E>\<C-Y>af\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("AF\<C-Y>\<C-N> \<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<BS>o\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A-a-fo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<C-L>\<C-E>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A-\<C-E>\<C-Y>F F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Aab\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Af\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Ao\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("AaF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Aa\<C-N>\<CR>a\<C-E>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Aaa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A \<C-Y>\<C-E>\<C-P>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A \<C-E>f\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<CR>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A-\<BS>f \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Af\<C-L>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A-\<C-E>f\<C-P>a\<C-E> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Afaab-\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-N>\<C-L>abF\<CR>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Aao\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<CR>-ab\<C-E>abfF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A-\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("AF\<C-P>f\<C-E>\<C-E>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A \<C-E>\<C-E>\<C-Y>f  \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<BS>\<C-L>F\<C-L>\<C-E>-a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A-\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<CR>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("AFafab-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<BS>\<BS>o-abfo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-N>Fab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<BS>-F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("AaF\<C-P>f\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Aa\<CR>ooa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<CR>f\<C-P> \<C-N>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-Y>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<CR>\<C-L>\<CR>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Aab\<C-Y>\<C-P>\<C-Y>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A \<C-L>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Afaboaab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("AF\<C-N>of\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Aa\<C-E> \<C-P>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-L>\<CR>\<C-E>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Af\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A-a\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<BS>\<C-E>\<C-Y>-F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A \<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<BS>afo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<C-Y>fof\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Afa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("AFabaFf\<C-N>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-N>\<C-P> o\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A-\<C-L>a\<C-L> -\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A  a\<C-P>\<C-N>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-E>\<C-N>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-P> \<C-P>ab\<BS> f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Aab\<BS>ab\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-L>\<C-E>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-N>oFaab\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("AF\<C-E>\<BS>fab\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-L>\<C-E>\<C-N>\<C-N>ab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Af\<C-N>o\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A  \<CR>\<C-L>\<C-Y>\<C-Y>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("Ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<CR>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<CR>\<CR>--\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-P>\<CR>FF\<C-N>ab\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A-abFoF-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<CR>\<BS>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("AF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Aabo-FF-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Aof\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A-\<CR>\<C-E>a\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("AF\<C-P>\<BS>\<BS>f\<C-L>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-P>\<C-L>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Aab\<C-P>\<C-L>\<C-L>\<CR>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-L>\<C-P>F\<C-N>-\<C-L>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A-\<C-N>\<C-L>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Aab\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("Ao\<C-P>F-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-E>\<C-P>\<CR>\<C-P>\<C-L>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Aab\<C-P>\<C-P> aaa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-Y>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Ao\<C-N>\<C-P>\<C-P>\<C-N>\<C-P>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Ao\<C-L>\<C-E>\<C-Y>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("AofFff\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("AF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A-\<BS>ab\<C-E>f\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-Y>aF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Aaab \<C-N> \<C-E>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A--\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Aabfff \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Ao\<C-L> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Affo f\<C-P>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A  \<C-P>\<C-L>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-N>--\<C-L>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Af-\<C-P>-oo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("AF\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<BS>\<CR>\<C-Y>\<CR>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Aaf\<C-E>o a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Aabo-a\<CR>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<BS>-\<C-P>\<CR>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-L>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-L>Faf\<C-Y>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-E>\<C-E>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("AF\<C-P>ab\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Ao\<C-N>\<C-E>abfo\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A- a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Ao\<C-P>\<C-P>\<BS>f--\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Aa\<BS>\<C-N>\<BS>\<C-Y>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A-\<C-P>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Aab\<BS> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<BS>\<BS> fFa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-L>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("Af\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("Af\<C-N>o-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-E>ab o-\<C-Y>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Aoa\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-P>\<C-P>\<C-Y>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<BS>o\<C-E>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Ao \<C-L>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-Y>F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("Aabab\<C-E>\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Aab o\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("A\<C-Y>fF\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A- \<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A \<C-P>\<C-P>F\<C-Y>\<C-Y>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-N>-\<C-Y>-F\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Aof\<C-Y>-\<CR>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A\<C-E>f\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Aab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<BS>Fo\<C-N>\<CR>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Aoab\<C-N>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("AoaF \<CR>o\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<BS>\<C-N> \<C-Y>o\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("AabF\<C-Y>-o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("Aab\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-Y>aof \<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A-F\<C-N>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("Aoab\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("Afa\<CR>\<C-Y>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("A\<C-E>\<BS>ao\<C-L>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['', 'fo'])
normal! G$
silent call feedkeys("A\<BS>\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("Af\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
silent call feedkeys("A\<C-P>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("Aa\<CR>-o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("AF\<C-E>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-P>\<C-N>a\<C-P>af\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
silent call feedkeys("A\<C-L>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Af--\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("A\<C-P>\<C-Y>o\<C-Y>-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
silent call feedkeys("Af \<C-L>\<C-L>o\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<CR>\<C-E>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
silent call feedkeys("Ao\<C-E> \<C-L>a-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
silent call feedkeys("A\<C-N>\<CR>-\<C-Y>o-\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
silent call feedkeys("AfF-\<BS>\<C-Y> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
silent call feedkeys("A\<C-P>o\<C-L>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("Ao FF \<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
silent call feedkeys("A \<BS>o-oa\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
silent call feedkeys("A\<C-E>\<CR>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['été étagère', 'é'])
normal! G$
silent call feedkeys("A\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
silent call feedkeys("A\<CR>\<C-L> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['one two three', 'two', 't'])
normal! G$
silent call feedkeys("A\<C-E> \<BS>f\<C-Y>F\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg
call append(line('$'), 'ZZ')
normal! G$.
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-N>x\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3Axxx\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<BS>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3Ax\<C-N>\<C-N>\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<C-P>\<BS>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3Axx\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3Ax\<BS>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-P>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-N>\<C-P>\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<BS>x\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-P>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-P>\<C-P>xx\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<BS>xx\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3Ax\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3Ax\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-N>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3Ax\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<BS>x\<BS>x\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<C-N>x\<C-P>\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3Ax\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-P>\<C-P>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3Ax\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3Ax\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-P>\<BS>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<C-N>x\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3Ax\<C-P>x\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-P>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-N>x\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3Axxxx\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-P>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<BS>\<BS>x\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-N>x\<C-P>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<BS>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-P>xx\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-N>\<C-P>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<BS>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<BS>x\<BS>\<BS>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3Axxx\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-P>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-P>\<BS>\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-P>\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<C-P>\<BS>\<C-N>\<BS>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<C-P>\<BS>\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<BS>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-N>\<BS>\<C-P>xx\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<BS>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-P>x\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<BS>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<C-N>\<BS>\<C-N>\<BS>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<C-P>x\<BS>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-P>\<C-P>\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3Axx\<C-P>\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3Ax\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<BS>\<BS>\<BS>x\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-P>\<C-P>\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-N>x\<BS>xx\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<BS>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<BS>x\<C-P>\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3Ax\<C-P>x\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<BS>\<BS>xx\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<BS>\<C-N>xx\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-N>x\<BS>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3Axx\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<C-P>\<BS>\<C-N>\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-P>x\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3Ax\<C-N>\<C-N>\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-P>x\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<C-N>\<BS>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3Ax\<C-P>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3Ax\<BS>\<BS>x\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noinsert
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-N>\<BS>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<BS>\<C-P>\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-N>\<C-N>x\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<BS>x\<BS>\<C-P>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-N>xx\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<C-P>\<BS>x\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3Ax\<BS>\<C-N>\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<C-N>\<BS>\<BS>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3Ax\<C-N>\<C-N>\<BS>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3Axx\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<BS>x\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3Ax\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<C-P>x\<C-N>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-N>xx\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3Axx\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-P>xx\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-N>\<BS>\<BS>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3Ax\<C-N>\<BS>\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3Ax\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-P>\<BS>\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<C-N>\<BS>x\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<BS>\<C-N>\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<BS>\<C-P>x\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<C-N>x\<BS>xx\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-P>x\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3Ax\<C-P>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3Ax\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3Ax\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3Ax\<C-N>\<BS>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-N>xx\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone,noinsert,longest
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<C-P>\<BS>x\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
" none
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<BS>\<C-P>xx\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<C-P>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-P>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menuone
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-P>\<C-N>\<BS>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-N>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=menu,longest ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<C-N>x\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-P>\<C-P>x\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<C-P>\<C-N>\<BS>\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic scs inf
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3Ax\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=noselect,menuone
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<BS>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set cot=longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G0
silent call feedkeys("3A\<BS>\<C-N>\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set isk+=-,.
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G0
silent call feedkeys("3A\<BS>\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3Axx\<C-P>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G0
silent call feedkeys("3A\<BS>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G0
silent call feedkeys("3A\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set ic inf
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G0
silent call feedkeys("3A\<C-N>\<BS>\<BS>x\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
normal! u
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-P>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("A\<C-E>o\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("Aa\<C-N>\<C-E>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("Ao\<C-Y>\<BS>o\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A \<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<C-P>\<C-Y>\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<BS>\<C-Y>\<BS>\<C-Y>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<C-E>\<BS> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A\<C-P>o\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("Aa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("Ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A \<C-P>\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-P> \<BS>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A\<C-N>\<C-E>\<C-E>\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("A\<C-N> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-N>\<C-Y>a\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-E>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("A\<C-E>\<C-Y>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("A\<C-E>a\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("Ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-E>  \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("Ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("Aa\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("A \<C-Y>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A\<C-E>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-N> \<C-Y>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("Aao\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("Aa\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-E>\<BS>\<C-E>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<C-P>\<BS>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A \<C-P>\<BS>\<C-Y> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("Aa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("Ao\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A\<C-Y>o\<BS>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-P>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<BS> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-Y>\<C-Y>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("Ao\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("Aao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("A\<C-Y>ao\<C-E>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A \<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-N> a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("Aa\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("A\<C-N>\<C-Y>ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("Ao\<C-Y> \<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<C-Y>\<C-N> \<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-P> \<C-N>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("A\<C-N>\<C-N>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-E> \<C-E>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<BS>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-Y>\<C-P>\<C-E>\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("Aa \<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("A\<C-N>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<BS>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<BS>\<BS>\<C-E>\<C-Y>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("A\<C-N>\<C-N>\<BS>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<C-Y>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("Ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<C-E>a\<C-N> \<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<C-Y>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("A\<C-P>\<C-Y>a\<C-E>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A\<C-Y>\<C-Y>\<C-P>\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("Ao\<C-P>\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A \<C-P>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("Ao\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<BS>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("Ao\<BS>\<C-P>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("Aa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("Aa\<C-N>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("Aa\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A\<C-E>\<C-E>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-Y>\<C-Y>\<C-E>a\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("Ao\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("Aa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("Aa\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<BS>\<BS>\<C-P>\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("Aoaoo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("Aa\<C-N>ao\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<C-P>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("A\<C-N>\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("A \<C-Y>\<C-P>\<C-Y>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A\<BS>\<C-E>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A\<C-N>\<C-N> \<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<C-P>\<C-E>\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-Y>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-N>\<BS>\<BS> \<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("Aaa\<C-P>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-P>\<BS>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("A\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("A\<C-P>\<C-N>a\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-N>\<C-E>ao\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("A \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("A \<C-E>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<C-N>\<C-Y>a\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<C-N>o\<C-E>\<C-E>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-P>\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<BS>\<BS>\<C-P>a\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("Aaa\<C-P>\<C-Y>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("A\<C-P>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<C-P> \<C-Y>\<C-N> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<C-P>\<C-E>\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-E>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A\<BS>\<C-N>\<C-P>o\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-N>o \<C-N>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-E>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("Ao\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-E>\<C-Y> \<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A \<C-P>\<C-P> o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("Aao\<C-P>\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("Ao\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<BS>\<C-Y>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("A\<C-N>\<C-N>o\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("Ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<C-P>\<C-P>oo\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("A\<C-N>\<BS>\<BS>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A\<C-P>\<C-N>\<C-Y>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<C-E>\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("Aa\<C-Y>a\<C-Y>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("A\<C-N> \<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<C-N>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("Aa\<BS>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<BS>o\<C-P>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("Aoa\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A\<C-N>o\<C-N>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("A\<C-P>\<C-N>\<C-N> \<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-Y>\<C-Y>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<C-P> \<BS>\<C-P> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A  \<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A \<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<C-Y>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-E>oo\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<C-N>\<C-P>\<BS>a\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A\<C-P>\<C-N>\<C-N>\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-E>\<C-N>\<C-E>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("A\<C-P>o\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<C-E> \<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("A \<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A\<BS> \<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<BS> \<C-Y>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("Ao\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("Aa \<C-P>\<C-N>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("Ao\<C-N>\<C-Y>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("A\<C-P>\<C-N>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A oo\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("Ao\<C-P>\<C-N>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-P>\<C-E>\<BS>a\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<BS>o\<C-P>\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<C-Y>\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("A\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<C-P>a\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-N>oo\<C-E>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("A\<C-N>\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A \<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A \<C-P>\<C-N>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("A o\<C-E>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("Aa o\<BS>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<BS>o\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<C-E> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("Ao\<BS>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<C-N>\<C-P>a\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<C-E>\<C-E>aa\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<C-E>\<C-N>\<C-N>\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("A\<C-P>\<C-N>  \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("Aa\<C-N>\<C-E>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<C-P> \<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-E>\<C-N>\<C-Y>\<BS>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A a\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-P>\<C-Y>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("Ao\<C-Y>\<BS>\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("A\<C-Y>\<C-N>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<C-P>o \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("Ao\<C-Y>\<BS>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<C-P>\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("Ao\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-Y>\<C-P>\<C-E>\<C-Y>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("Ao\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("Aoa\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("A\<C-N>\<C-E>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-N> \<C-P> \<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<BS>\<C-N> a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("Ao\<BS>\<BS>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A\<C-N>\<C-Y>\<C-Y>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A o\<BS>o\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<C-N>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-E>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("A\<C-Y> \<C-Y>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("Aa\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<BS>\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("A\<C-E>\<BS> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-N>o\<C-P>\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A \<C-E>\<C-E> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("Aa\<C-Y>o\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("A\<C-Y>\<BS>\<C-N>a\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("A\<C-P>\<BS>\<C-N> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<C-Y>o\<C-N> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("A\<C-E> o\<C-N>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("A\<C-Y>\<BS>\<C-P>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['alpha beta', 'alpine alp', 'al'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-E>\<C-E>\<C-N>a\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A \<C-Y>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("Ao\<C-P>\<BS>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A \<C-E>\<C-N>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['x-y x-z', 'xy xz', 'x'])
normal! G$
call feedkeys("A\<C-N>o\<C-E> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("A\<C-E>a\<C-P>\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A\<C-N>o\<BS>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("A\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("A \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['one two three', 'two', 't'])
normal! G$
call feedkeys("Aa\<C-E>\<C-E>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-Y>aa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("Aa\<C-Y> o\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A a o\<BS>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['a b ab abc abcd', 'ab', 'a'])
normal! G$
call feedkeys("Aa\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-N>\<C-P>\<C-Y>\<C-N>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['日本語テスト 日本 abc', '日', '日本'])
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-E>\<C-Y>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=
call setline(1, ['été étagère', 'é'])
normal! G$
call feedkeys("A\<BS>\<C-E>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("A\<C-P>a\<C-E> \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=longest
call setline(1, ['foo bar', 'foo'])
normal! G$
call feedkeys("A\<C-P>o\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-N>\<C-N>\<C-Y>\<C-P>\<C-P>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A\<C-N>o\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=menuone
call setline(1, ['hello hello', 'hell hel'])
normal! G$
call feedkeys("A\<C-P>\<C-P>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set ic
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A\<BS>\<C-N> aa\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['foobar food fool', 'foo fa Foobaz FOOT', 'fob', 'fo'])
normal! G$
call feedkeys("Aoo\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['foo_bar foo-bar foo.bar fooBar', 'foo', 'foo_'])
normal! G$
call feedkeys("A\<C-N>a \<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['', 'fo'])
normal! G$
call feedkeys("A\<BS>\<C-N>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
" none
call setline(1, ['Hello hello HELLO', 'hel', 'He'])
normal! G$
call feedkeys("A\<C-E>a\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
"---
set noshowmode
set cot=noinsert
call setline(1, ['Foo foo FOO fOO Foobar foobar FOOBAR', 'fo', 'Fo'])
normal! G$
call feedkeys("A\<C-Y>\<Esc>", 'xt')
echo string(getline(1,'$')) line('.') col('.')
