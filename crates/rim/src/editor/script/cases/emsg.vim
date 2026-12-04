go abc
echo line('.') col('.')
"---
call setline(1, ['a', 'b', 'c'])
go 3x
echo line('.') col('.')
"---
resize x
echo winheight(0)
"---
resize +x
echo winheight(0)
"---
vertical resize x
echo winwidth(0)
"---
vertical foo
echo winnr('$')
"---
vertical
echo winnr('$')
"---
messages x
"---
messages clear x
"---
syntax x
"---
syntax onx
"---
normal! n
echo line('.')
"---
call setline(1, ['a', 'b'])
normal! dn
echo getline(1, '$')
"---
call setline(1, ['a', 'b'])
normal! N
"---
call setline(1, ['ab', 'cd', 'ab'])
2
silent exe "normal! /ab/x\r"
echo line('.') col('.')
"---
call setline(1, ['ab', 'cd', 'ab'])
2
silent exe "normal! /ab/e+x\r"
echo line('.') col('.')
"---
call setline(1, ['ab', 'cd', 'ab'])
2
silent exe "normal! /ab/s1\r"
echo line('.') col('.')
"---
call setline(1, ['a', 'b', 'c'])
5fold
echo foldclosed(1)
"---
call setline(1, ['a', 'b', 'c'])
1,9fold
echo foldclosed(1)
"---
call setline(1, ['a', 'b', 'c'])
.+5fold
"---
call setline(1, ['a', 'b', 'c'])
'zfold
"---
call setline(1, ['a', 'b', 'c'])
1,3foldopen
2,9foldclose
"---
call setline(1, ['a', 'b', 'c'])
1,9folddoopen echo 1
"---
foobar
"---
call setline(1, ['a', 'b', 'c'])
2,1fold
echo foldclosed(1)
"---
call setline(1, ['ab', 'cd', 'ab'])
2
silent exe "normal! /ab/-\r"
echo line('.') col('.')
"---
call setline(1, ['ab', 'cd', 'ab', 'ef'])
2
silent exe "normal! /ab/b-x\r"
echo line('.') col('.')
"---
call setline(1, ['abc', 'cd', 'abc'])
2
silent exe "normal! /ab/e2x\r"
echo line('.') col('.')
"---
resize 3x
echo winheight(0)
"---
split
resize -3x
echo winheight(0)
"---
resize
echo winheight(0)
