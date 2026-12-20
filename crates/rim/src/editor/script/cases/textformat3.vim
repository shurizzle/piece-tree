set tw=10 fo=tca
call setline(1, '')
call feedkeys("ihello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, '')
call feedkeys("ihello world again and more text here\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tcaw
call setline(1, '')
call feedkeys("ihello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, '')
call feedkeys("ihello world \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tcaw
call setline(1, '')
call feedkeys("ihello world \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, 'hello world again')
call feedkeys("A \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, '')
call feedkeys("ihello world again\<Left>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, '')
call feedkeys("ihello world again\<BS>\<BS>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, '')
call feedkeys("ione two three four five six seven\<C-W>\<C-W>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, 'hello world again')
call feedkeys("A more\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, '')
call feedkeys("ihello world again\<Tab>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
set sw=2
call setline(1, '')
call feedkeys("ihello\<Enter>world again more text\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, '')
call feedkeys("ihello world again\<Tab>\<C-D>\<C-T>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tcqa2
call setline(1, ['  hello world', '    next line here'])
call feedkeys("A again and more\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, ['one two three ', 'four five six', 'seven eight nine'])
normal! 2G
normal! dd
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, ['one two three four', 'five six seven eight'])
normal! 2G
normal! x
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, ['hello world again'])
call feedkeys("0cwXX\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, ['hello world ', 'again more'])
normal! VjJ
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, ['hello world ', 'again more'])
normal! J
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, ['hello world again and more'])
normal! >>
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=ac
set comments=://
call setline(1, ['// hello world again and more', 'plain text line here more'])
call feedkeys("A x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, '')
call feedkeys("ihello world again and then some\<C-T>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tcaw
call setline(1, '')
call feedkeys("ihello world again more text here and more words<x>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, ['hello world again'])
let @a = "one two three\n"
normal! G
normal! "ap
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, ['aa bb cc dd ee ff', 'gg hh ii jj kk'])
normal! gg
normal! Vj
exe "normal gq"
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, ['hello world again more'])
normal! gg
exe "normal gq"
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tca
call setline(1, '')
call feedkeys("ihello world again\<Esc>u", 'xt')
echo getline(1, '$') line('.') col('.')
