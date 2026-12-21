set columns=80 wm=70 fo=tca
call setline(1, '')
call feedkeys("ihello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set columns=80 tw=10 wm=5 fo=tca
call setline(1, '')
call feedkeys("ihello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set columns=80 wm=0 fo=tca
call setline(1, '')
call feedkeys("ihello world again and more text here\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set columns=80 number wm=70 fo=tca
call setline(1, '')
call feedkeys("ihello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tcr comments=://
call setline(1, ['// foo bar'])
call feedkeys("A\<Enter>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tcr comments=://
call setline(1, ['# foo bar'])
call feedkeys("A\<Enter>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tcr
call setline(1, ['/* foo bar'])
call feedkeys("A\<Enter>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tcr
call setline(1, [' * foo bar'])
call feedkeys("A\<Enter>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tcr
call setline(1, ['/* foo */'])
call feedkeys("A\<Enter>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tcr
call setline(1, ['// foo bar'])
call feedkeys("0f b\<Enter>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tc
call setline(1, ['// foo bar'])
call feedkeys("A\<Enter>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tco comments=://
call setline(1, ['// foo bar'])
normal! o
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tco comments=://
call setline(1, ['// foo bar'])
normal! O
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tco
call setline(1, ['/* foo bar'])
normal! o
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tco
call setline(1, ['/* foo bar'])
normal! O
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tco
call setline(1, [' * foo bar'])
normal! o
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tco
call setline(1, [' * foo bar'])
normal! O
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tc
call setline(1, ['// foo bar'])
normal! o
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tc
call setline(1, '')
call feedkeys("Rhello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tc
call setline(1, ['hello world again'])
call feedkeys("0RXX YY ZZ more\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=ta
call setline(1, '')
call feedkeys("Rhello world again\<BS>\<BS>\<BS>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tc
call setline(1, '')
call feedkeys("gRhello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tc
call setline(1, ['hello world again', 'next line content'])
call feedkeys("gRhello world again more\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=ta
call setline(1, ['hello world again', 'next line content'])
call feedkeys("gRhello world again more\<BS>\<BS>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tc comments=://
call setline(1, ['// hello world again'])
call feedkeys("gRhello world again and more\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tcr comments=://
call setline(1, ['// hello world'])
call feedkeys("gRhello world again and more\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tcq
call setline(1, ['/* hello world again */'])
call feedkeys("gRhello world again\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tco
call setline(1, [' */'])
normal! o
echo getline(1, '$') line('.') col('.')
"---
set tw=10 fo=tco
call setline(1, [' */'])
normal! O
echo getline(1, '$') line('.') col('.')
"---
set cindent et sw=2 tw=20 fo=tcq
call setline(1, ['if (x) {', '      alpha beta gamma delta'])
call feedkeys("jA x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set cindent et sw=2 tw=20 fo=tcq cinkeys=0{,0},0),:,0#,!,^F,O,e
call setline(1, ['if (x) {', '      alpha beta gamma delta'])
call feedkeys("jA x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set cindent et sw=2 tw=20 fo=tcq cinkeys=0{,0},0),:,0#,!,^F,0o,O,e
call setline(1, ['if (x) {', '      alpha beta gamma delta'])
call feedkeys("jA x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set cindent et sw=2 tw=20 fo=tcq
call setline(1, ['if (x) {', '      alpha beta gamma delta', 'next'])
normal! 2G
normal gqq
echo getline(1, '$') line('.') col('.')
"---
set cindent et sw=2 tw=20 fo=tcq/ comments=://
call setline(1, ['if (x) {', '      y; // alpha beta gamma delta', 'next'])
normal! 2G
normal gqq
echo getline(1, '$') line('.') col('.')
"---
set cindent et sw=2 tw=20 fo=tcq comments=://
call setline(1, ['if (x) {', '      y; // alpha beta gamma delta', 'next'])
normal! 2G
normal gqq
echo getline(1, '$') line('.') col('.')
"---
set cindent et sw=2 tw=20 fo=tcq
call setline(1, ['if (x) {', '      alpha beta gamma delta', 'next'])
call feedkeys("j$gR x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set cindent et sw=2 tw=20 fo=tcq
call setline(1, ['if (x) {', '      alpha beta gamma delta', '}'])
call feedkeys("j$gR x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
"---
set cindent et sw=2 tw=20 fo=tcq comments=://
call setline(1, ['if (x) {', '      // alpha beta gamma delta', 'next'])
call feedkeys("j$gR x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.')
