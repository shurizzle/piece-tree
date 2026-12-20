set tw=10
set fo=tcq
call setline(1, '')
call feedkeys("ihello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1)
"---
set tw=10
set fo=tcq
call setline(1, '')
call feedkeys("ihello world again and more text here\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1)
"---
set tw=10
set fo=tcqn
call setline(1, '')
call feedkeys("i1. hello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
call setline(1, '// ')
call feedkeys("Ahello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
call setline(1, '  // ')
call feedkeys("Ahello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
call setline(1, '/* ')
call feedkeys("Ahello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
call setline(1, '  /* ')
call feedkeys("Ahello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcql
call setline(1, 'hello world again')
call feedkeys("A zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
call setline(1, '')
call feedkeys("i12345678901234567890\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
call setline(1, 'hello world again')
call feedkeys("gg0iXX \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
call setline(1, '')
call feedkeys("ihello world again\<Esc>", 'xt')
normal! u
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
call setline(1, '')
call feedkeys("ihello world again\<Esc>", 'xt')
echo getline(1, '$') getpos("'[") getpos("']") getpos('.')
"---
set tw=10
set fo=tcqw
call setline(1, '')
call feedkeys("ihello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
call setline(1, 'hello ')
call feedkeys("Aworld again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=0
set fo=tcq
call setline(1, '')
call feedkeys("ihello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
call setline(1, '')
call feedkeys("ione two three four five six seven eight nine ten eleven twelve\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') virtcol('.')
"---
set tw=10
set fo=tq
call setline(1, '// ')
call feedkeys("Ahello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
call setline(1, '')
call feedkeys("ihello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tn
call setline(1, '')
call feedkeys("ihello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcqn
call setline(1, '// ')
call feedkeys("A1. hello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
call setline(1, 'hello world again')
call feedkeys("gg0ehiXX \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
set noexpandtab
call setline(1, "\t")
call feedkeys("Ahello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
call setline(1, '')
call feedkeys("i日本語 テキスト テスト です\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcqv
call setline(1, 'hello ')
call feedkeys("Aworld again more\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq1
call setline(1, '')
call feedkeys("ia b c d e f g h i j k l\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcqp
call setline(1, '')
call feedkeys("iMr. Smith went home again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
call setline(1, 'hello world again and more')
call cursor(1, 4)
normal! ma
call feedkeys("iXX \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') getpos("'a")
"---
set tw=10
set fo=tcq
call setline(1, '')
call feedkeys("ihello world again\<Esc>", 'xt')
normal! u
normal! 0.
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
call setline(1, '/* hello */')
call feedkeys("A world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
call setline(1, '# ')
call feedkeys("Ahello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
set comments=://,s1:/*,mb:*,ex:*/
call setline(1, '/* ')
call feedkeys("Ahello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcqn
set formatlistpat=^\ \*
call setline(1, '')
call feedkeys("i* hello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcqn
call setline(1, '')
call feedkeys("i1. one two three four five six seven eight nine ten\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcqw
call setline(1, 'hello world again')
call feedkeys("A more words here\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10
set fo=tcq
set expandtab
call setline(1, '    ')
call feedkeys("Ahello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=1
set fo=tcq
call setline(1, '')
call feedkeys("ihello world\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
