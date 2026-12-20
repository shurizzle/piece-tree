set report=999999
set tw=2 fo=tm
call setline(1, ['abc ＸＹＺ'])
silent normal! gggqgq
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=1 fo=tm
call setline(1, ['abcＸＹ', 'aＸ b', 'Ｘ　Ｙ'])
exe "normal! gggqgqj0gqgqj0gqgq"
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=2 fo=tm
call setline(1, ['ＸＹＺ', 'aＸ', 'abＸ', 'abcＸ', 'abＸ c', 'abＸＹ'])
exe "normal! gggqgqj0gqgqj0gqgqj0gqgqj0gqgqj0gqgq"
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=3 fo=tm
call setline(1, ['abＸ，cd', 'Ｘ「Ｙ」', 'Ｘ——Ｙ', 'Ｘ…Ｙ', 'a（b）c'])
exe "normal! gggqgqj0gqgqj0gqgqj0gqgqj0gqgq"
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=3 fo=tm]
call setline(1, ['ＸＹＺ', 'aＸ，b'])
exe "normal! gggqgqj0gqgq"
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=4 fo=tm
call setline(1, ['a（b）cd', 'abＸ」Ｙcd'])
exe "normal! gggqgqj0gqgq"
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=2 fo=tm
call setline(1, '')
call feedkeys("iＸＹＺa\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=3 fo=tm
call setline(1, '')
call feedkeys("iＸＹa，bＺc\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=3 fo=tm
call setline(1, '')
call feedkeys("iabcＸ，Ｙ\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=3 fo=tmb
call setline(1, 'Ｘ')
call feedkeys("AＹＺabcd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=3 fo=tM
call setline(1, ['foo Ｘ', 'bar', 'Ｘ', 'Ｙ', 'a', 'Ｘ'])
silent normal! 1GJ
silent normal! 2GJ
silent normal! 4GJ
silent normal! 5GJ
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=3 fo=tB
call setline(1, ['a 。', 'b', '。', 'c', 'a', '。'])
silent normal! 1GJ
silent normal! 2GJ
silent normal! 4GJ
silent normal! 5GJ
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=3 fo=tMB
call setline(1, ['foo Ｘ', 'Ｙbar', 'a 。', '（b', 'x', 'y'])
silent normal! 1GJ
silent normal! 2GJ
silent normal! 4GJ
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=10 fo=tM
call setline(1, ['alpha Ｘ', 'beta', 'Ｙ gamma', 'delta'])
exe "normal! ggV3jgq"
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=10 fo=tB
call setline(1, ['alpha 。', 'beta', '（ gamma', 'delta'])
exe "normal! ggV3jgq"
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=10 fo=tcn
call setline(1, '')
call feedkeys("gR1. hello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=8 fo=tcn
call setline(1, ['# 1. hello world'])
call cursor(1, 16)
call feedkeys("gR more\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=8 fo=tnc comments=:#
call setline(1, ['# 1. hello world'])
call feedkeys("A more again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=8 fo=tnc comments=://
call setline(1, ['// 1. hello world', 'next'])
call cursor(1, 18)
call feedkeys("gR more again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=20 fo=tcn comments=s1:/*,mb:*,ex:*/
call setline(1, '')
call feedkeys("gR/* 1. hello world and more\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=12 fo=tn comments=:#
call setline(1, ['# 1 xxxxx yyyyy'])
silent normal! gggqgq
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=12 fo=tnq comments=:#
call setline(1, ['# 1 xxxxx yyyyy'])
silent normal! gggqgq
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=5 fo=qn comments=:#
call setline(1, ['# 1 a b c d'])
silent normal! gggqq
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=5 fo=tn comments=:#
call setline(1, ['# 1 a b c d'])
silent normal! gggqq
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=8 fo=ton comments=:#
call setline(1, ['# 1. hello'])
silent normal! o
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=8 fo=tn comments=:#
call setline(1, ['1. hello'])
silent normal! o
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=8 fo=to comments=:#
call setline(1, ['1. hello'])
silent normal! o
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=8 fo=taon comments=:#
call setline(1, ['1. hello world'])
call feedkeys("A more text\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=8 fo=tnc comments=:#
call setline(1, ['# 1. hello world'])
call feedkeys("A again more text\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=8 fo=tnc comments=s1:/*,mb:*,ex:*/
call setline(1, ['/* 1. hello world'])
call feedkeys("A again more text\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set tw=20 fo=ta2c
call setline(1, ['  hello world', '    next line here'])
call feedkeys("A again and more\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set columns=80 tw& wm=70 fo=tca
call setline(1, '')
call feedkeys("q:ihello world again\<Esc>\<C-C>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set columns=80 tw& wm=70 fo=tca number
call setline(1, '')
call feedkeys("q:ihello world again\<Esc>\<C-C>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set report=999999
set columns=80 tw& wm=0 fo=tca
call setline(1, '')
call feedkeys("q:ihello world again and more text\<Esc>\<C-C>", 'xt')
echo getline(1, '$') line('.') col('.')
