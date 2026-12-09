call setline(1, ['one two', 'three four five', 'six'])
normal! G$
silent call feedkeys("A\<PageDown>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! G$
silent call feedkeys("A\<PageUp>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! G$
silent call feedkeys("A\<Down>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! G$
silent call feedkeys("A\<Up>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! G$
silent call feedkeys("A\<PageDown>\<PageUp>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! G$
silent call feedkeys("A\<PageUp>\<PageDown>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! G$
silent call feedkeys("A\<Down>x\<Up>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! G$
silent call feedkeys("i\<PageDown>x\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! G$
silent call feedkeys("a\<PageUp>x\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! G$
silent call feedkeys("A\<S-Down>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! G$
silent call feedkeys("A\<S-Up>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! gg0
silent call feedkeys("A\<PageDown>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! gg0
silent call feedkeys("A\<PageUp>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! gg0
silent call feedkeys("A\<Down>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! gg0
silent call feedkeys("A\<Up>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! gg0
silent call feedkeys("A\<PageDown>\<PageUp>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! gg0
silent call feedkeys("A\<PageUp>\<PageDown>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! gg0
silent call feedkeys("A\<Down>x\<Up>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! gg0
silent call feedkeys("i\<PageDown>x\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! gg0
silent call feedkeys("a\<PageUp>x\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! gg0
silent call feedkeys("A\<S-Down>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! gg0
silent call feedkeys("A\<S-Up>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! 2G3|
silent call feedkeys("A\<PageDown>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! 2G3|
silent call feedkeys("A\<PageUp>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! 2G3|
silent call feedkeys("A\<Down>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! 2G3|
silent call feedkeys("A\<Up>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! 2G3|
silent call feedkeys("A\<PageDown>\<PageUp>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! 2G3|
silent call feedkeys("A\<PageUp>\<PageDown>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! 2G3|
silent call feedkeys("A\<Down>x\<Up>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! 2G3|
silent call feedkeys("i\<PageDown>x\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! 2G3|
silent call feedkeys("a\<PageUp>x\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! 2G3|
silent call feedkeys("A\<S-Down>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
"---
call setline(1, ['one two', 'three four five', 'six'])
normal! 2G3|
silent call feedkeys("A\<S-Up>\<Esc>", 'xt')
echo getline(1,'$') line('.') col('.')
