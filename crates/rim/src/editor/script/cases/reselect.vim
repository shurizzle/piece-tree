set report=0
call setline(1, ['  foo bar foo', 'tab\there\tx', 'alpha beta gamma delta', '日本語 text ünï'])
call cursor(4, 7)
silent! execute "normal! Vjlly"
echo getline(1, '$') getcurpos()
call cursor(4, 10)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', '', 'alpha beta gamma delta', 'tab\there\tx', 'x', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', '  foo bar foo'])
call cursor(7, 4)
silent! execute "normal! \<C-V>lcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(8, 8)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'alpha beta gamma delta', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', 'x'])
call cursor(6, 5)
silent! execute "normal! vef cX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(5, 4)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '日本語 text ünï', 'x', '  foo bar foo'])
call cursor(3, 2)
silent! execute "normal! \<C-V>2jhcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(4, 6)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '  foo bar foo', '', 'last foo line here', 'alpha beta gamma delta', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'x'])
call cursor(6, 8)
silent! execute "normal! \<C-V>2jhcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(7, 9)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'last foo line here', 'tab\there\tx'])
call cursor(1, 7)
silent! execute "normal! \<C-V>$~"
echo getline(1, '$') getcurpos()
call cursor(3, 9)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['', 'alpha beta gamma delta', 'x'])
call cursor(1, 8)
silent! execute "normal! v2j~"
echo getline(1, '$') getcurpos()
call cursor(3, 3)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'x', 'last foo line here', 'tab\there\tx', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'alpha beta gamma delta'])
call cursor(1, 5)
silent! execute "normal! \<C-V>$~"
echo getline(1, '$') getcurpos()
call cursor(5, 2)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'alpha beta gamma delta', 'x', '  foo bar foo', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(4, 4)
silent! execute "normal! \<C-V>2j>"
echo getline(1, '$') getcurpos()
call cursor(4, 10)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', 'x'])
call cursor(3, 3)
silent! execute "normal! \<C-V>wu"
echo getline(1, '$') getcurpos()
call cursor(1, 10)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', '日本語 text ünï', '  foo bar foo', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', 'x', ''])
call cursor(7, 5)
silent! execute "normal! \<C-V>le>"
echo getline(1, '$') getcurpos()
call cursor(5, 1)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '  foo bar foo', 'tab\there\tx', 'alpha beta gamma delta', '日本語 text ünï'])
call cursor(3, 8)
silent! execute "normal! \<C-V>3ld"
echo getline(1, '$') getcurpos()
call cursor(1, 3)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'tab\there\tx', 'last foo line here', 'x', 'alpha beta gamma delta'])
call cursor(5, 8)
silent! execute "normal! V2jhu"
echo getline(1, '$') getcurpos()
call cursor(3, 1)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'alpha beta gamma delta', '', 'x', '  foo bar foo', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(3, 5)
silent! execute "normal! \<C-V>3ljlu"
echo getline(1, '$') getcurpos()
call cursor(1, 1)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['日本語 text ünï', 'last foo line here', '', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(4, 3)
silent! execute "normal! Vf 3ld"
echo getline(1, '$') getcurpos()
call cursor(4, 9)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'alpha beta gamma delta', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', '日本語 text ünï', '  foo bar foo', ''])
call cursor(7, 2)
silent! execute "normal! vk~"
echo getline(1, '$') getcurpos()
call cursor(5, 4)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['日本語 text ünï', 'tab\there\tx', 'alpha beta gamma delta', 'last foo line here'])
call cursor(4, 2)
silent! execute "normal! \<C-V>e2jcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(3, 1)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', 'alpha beta gamma delta', 'x', '日本語 text ünï', ''])
call cursor(7, 2)
silent! execute "normal! v0ly"
echo getline(1, '$') getcurpos()
call cursor(7, 6)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '  foo bar foo', 'last foo line here', 'x', 'abcdefghijklmnopqrstuvwxyz', '', 'alpha beta gamma delta'])
call cursor(7, 5)
silent! execute "normal! Vjd"
echo getline(1, '$') getcurpos()
call cursor(7, 6)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'alpha beta gamma delta', 'x', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', ''])
call cursor(5, 5)
silent! execute "normal! \<C-V>2jh>"
echo getline(1, '$') getcurpos()
call cursor(4, 6)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['last foo line here', '', 'alpha beta gamma delta', 'x', 'tab\there\tx', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo'])
call cursor(5, 7)
silent! execute "normal! \<C-V>j>"
echo getline(1, '$') getcurpos()
call cursor(4, 8)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', '  foo bar foo', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', '', 'alpha beta gamma delta', 'last foo line here', 'x'])
call cursor(5, 4)
silent! execute "normal! v3lj2jhy"
echo getline(1, '$') getcurpos()
call cursor(3, 9)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['x', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', 'alpha beta gamma delta', '', 'last foo line here'])
call cursor(3, 7)
silent! execute "normal! Vf u"
echo getline(1, '$') getcurpos()
call cursor(4, 7)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'tab\there\tx', 'x', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', '', '日本語 text ünï'])
call cursor(4, 7)
silent! execute "normal! \<C-V>je>"
echo getline(1, '$') getcurpos()
call cursor(3, 10)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['', 'tab\there\tx', '  foo bar foo', '日本語 text ünï', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', 'x', 'last foo line here'])
call cursor(4, 5)
silent! execute "normal! Vwd"
echo getline(1, '$') getcurpos()
call cursor(5, 5)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz', '', '日本語 text ünï', 'alpha beta gamma delta'])
call cursor(1, 1)
silent! execute "normal! vf lu"
echo getline(1, '$') getcurpos()
call cursor(6, 3)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'last foo line here', '', 'tab\there\tx', 'alpha beta gamma delta', '日本語 text ünï'])
call cursor(4, 6)
silent! execute "normal! \<C-V>$eu"
echo getline(1, '$') getcurpos()
call cursor(1, 7)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'x', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', '  foo bar foo', '日本語 text ünï', 'alpha beta gamma delta'])
call cursor(1, 7)
silent! execute "normal! \<C-V>$>"
echo getline(1, '$') getcurpos()
call cursor(4, 4)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'last foo line here', 'alpha beta gamma delta', '', 'x'])
call cursor(3, 7)
silent! execute "normal! \<C-V>jjl~"
echo getline(1, '$') getcurpos()
call cursor(4, 3)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(1, 3)
silent! execute "normal! v0f >"
echo getline(1, '$') getcurpos()
call cursor(3, 5)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'alpha beta gamma delta', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx'])
call cursor(5, 1)
silent! execute "normal! V0f ~"
echo getline(1, '$') getcurpos()
call cursor(3, 10)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', '  foo bar foo', '日本語 text ünï'])
call cursor(6, 4)
silent! execute "normal! v$eu"
echo getline(1, '$') getcurpos()
call cursor(2, 5)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', '  foo bar foo', 'alpha beta gamma delta', 'x'])
call cursor(4, 6)
silent! execute "normal! \<C-V>2j>"
echo getline(1, '$') getcurpos()
call cursor(6, 5)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', '  foo bar foo', 'last foo line here', ''])
call cursor(1, 4)
silent! execute "normal! vf 2jh>"
echo getline(1, '$') getcurpos()
call cursor(3, 5)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '  foo bar foo', '日本語 text ünï', 'x'])
call cursor(2, 4)
silent! execute "normal! Vjl2jh~"
echo getline(1, '$') getcurpos()
call cursor(2, 8)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'last foo line here', '日本語 text ünï'])
call cursor(2, 5)
silent! execute "normal! Vj>"
echo getline(1, '$') getcurpos()
call cursor(1, 1)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'alpha beta gamma delta', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz', 'x', 'tab\there\tx'])
call cursor(1, 5)
silent! execute "normal! v3l>"
echo getline(1, '$') getcurpos()
call cursor(4, 3)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', '  foo bar foo', 'alpha beta gamma delta', '', 'last foo line here'])
call cursor(5, 1)
silent! execute "normal! \<C-V>$u"
echo getline(1, '$') getcurpos()
call cursor(5, 7)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'alpha beta gamma delta', '  foo bar foo', 'last foo line here', 'x'])
call cursor(1, 1)
silent! execute "normal! vjl2jhu"
echo getline(1, '$') getcurpos()
call cursor(1, 6)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '日本語 text ünï', 'x', 'last foo line here', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', ''])
call cursor(6, 2)
silent! execute "normal! \<C-V>$ly"
echo getline(1, '$') getcurpos()
call cursor(6, 3)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['日本語 text ünï', 'tab\there\tx', 'last foo line here', '', 'abcdefghijklmnopqrstuvwxyz', 'x', '  foo bar foo'])
call cursor(6, 8)
silent! execute "normal! \<C-V>f u"
echo getline(1, '$') getcurpos()
call cursor(7, 5)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['x', 'alpha beta gamma delta', '日本語 text ünï', 'tab\there\tx', '  foo bar foo', '', 'last foo line here'])
call cursor(7, 6)
silent! execute "normal! \<C-V>ee~"
echo getline(1, '$') getcurpos()
call cursor(3, 9)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'last foo line here', 'tab\there\tx', '', 'alpha beta gamma delta'])
call cursor(3, 8)
silent! execute "normal! \<C-V>f ~"
echo getline(1, '$') getcurpos()
call cursor(5, 1)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here'])
call cursor(4, 6)
silent! execute "normal! \<C-V>ju"
echo getline(1, '$') getcurpos()
call cursor(3, 4)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz', '', 'tab\there\tx', '日本語 text ünï', 'x', '  foo bar foo'])
call cursor(2, 2)
silent! execute "normal! Vj2jhcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(1, 10)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'x', 'tab\there\tx', '', '  foo bar foo', '日本語 text ünï'])
call cursor(3, 7)
silent! execute "normal! Vf 2jhy"
echo getline(1, '$') getcurpos()
call cursor(5, 8)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', '  foo bar foo', 'tab\there\tx', 'last foo line here'])
call cursor(3, 6)
silent! execute "normal! \<C-V>k2jhcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(5, 7)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', 'x', '日本語 text ünï'])
call cursor(4, 5)
silent! execute "normal! v3lly"
echo getline(1, '$') getcurpos()
call cursor(3, 8)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', '  foo bar foo', '日本語 text ünï', 'last foo line here', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(3, 3)
silent! execute "normal! \<C-V>$w~"
echo getline(1, '$') getcurpos()
call cursor(6, 7)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['last foo line here', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', '', 'x', 'tab\there\tx', '日本語 text ünï'])
call cursor(3, 8)
silent! execute "normal! v0>"
echo getline(1, '$') getcurpos()
call cursor(1, 2)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'x', ''])
call cursor(3, 2)
silent! execute "normal! \<C-V>wjcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(3, 1)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'x'])
call cursor(2, 2)
silent! execute "normal! \<C-V>3lj>"
echo getline(1, '$') getcurpos()
call cursor(3, 4)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['', 'last foo line here', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'tab\there\tx', 'x', 'alpha beta gamma delta'])
call cursor(6, 5)
silent! execute "normal! v0jlu"
echo getline(1, '$') getcurpos()
call cursor(2, 4)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '', 'x', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(1, 3)
silent! execute "normal! \<C-V>wjl~"
echo getline(1, '$') getcurpos()
call cursor(3, 8)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', '  foo bar foo', '', 'last foo line here'])
call cursor(4, 3)
silent! execute "normal! veu"
echo getline(1, '$') getcurpos()
call cursor(2, 6)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'x', '', 'alpha beta gamma delta'])
call cursor(1, 4)
silent! execute "normal! \<C-V>2jhkd"
echo getline(1, '$') getcurpos()
call cursor(4, 6)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'tab\there\tx', 'x'])
call cursor(2, 5)
silent! execute "normal! \<C-V>2jhcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(1, 6)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'x', 'alpha beta gamma delta'])
call cursor(1, 5)
silent! execute "normal! \<C-V>ey"
echo getline(1, '$') getcurpos()
call cursor(1, 7)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'alpha beta gamma delta', 'tab\there\tx'])
call cursor(3, 3)
silent! execute "normal! \<C-V>$3l~"
echo getline(1, '$') getcurpos()
call cursor(3, 7)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', 'x', '日本語 text ünï', '', 'alpha beta gamma delta'])
call cursor(3, 5)
silent! execute "normal! \<C-V>$d"
echo getline(1, '$') getcurpos()
call cursor(6, 6)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', '日本語 text ünï', 'x', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', 'tab\there\tx'])
call cursor(7, 4)
silent! execute "normal! \<C-V>e~"
echo getline(1, '$') getcurpos()
call cursor(2, 7)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'last foo line here', 'x', '  foo bar foo', '日本語 text ünï', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(7, 7)
silent! execute "normal! \<C-V>$wcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(4, 7)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '', 'last foo line here'])
call cursor(3, 5)
silent! execute "normal! \<C-V>e3ljcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(3, 4)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'x', 'tab\there\tx'])
call cursor(3, 6)
silent! execute "normal! \<C-V>0cX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(3, 7)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', '  foo bar foo', 'x', '日本語 text ünï', ''])
call cursor(2, 1)
silent! execute "normal! \<C-V>$d"
echo getline(1, '$') getcurpos()
call cursor(7, 4)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'last foo line here', 'x', 'abcdefghijklmnopqrstuvwxyz', '', '  foo bar foo', 'tab\there\tx', 'alpha beta gamma delta'])
call cursor(7, 2)
silent! execute "normal! \<C-V>w>"
echo getline(1, '$') getcurpos()
call cursor(1, 7)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', '  foo bar foo', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', 'x', '日本語 text ünï', 'tab\there\tx'])
call cursor(4, 7)
silent! execute "normal! v3lj2ju"
echo getline(1, '$') getcurpos()
call cursor(3, 3)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', '', '  foo bar foo', '日本語 text ünï', 'x', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(6, 4)
silent! execute "normal! \<C-V>kcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(2, 7)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['日本語 text ünï', 'last foo line here', 'alpha beta gamma delta'])
call cursor(2, 8)
silent! execute "normal! \<C-V>$cX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(3, 6)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'last foo line here', 'tab\there\tx', 'x'])
call cursor(3, 5)
silent! execute "normal! Vk3lcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(3, 3)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['tab\there\tx', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(1, 4)
silent! execute "normal! \<C-V>f >"
echo getline(1, '$') getcurpos()
call cursor(3, 8)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', 'x', '日本語 text ünï', '', '  foo bar foo', 'last foo line here', 'tab\there\tx'])
call cursor(2, 4)
silent! execute "normal! \<C-V>w2jd"
echo getline(1, '$') getcurpos()
call cursor(6, 3)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', '  foo bar foo', 'x'])
call cursor(3, 2)
silent! execute "normal! \<C-V>3ljjl~"
echo getline(1, '$') getcurpos()
call cursor(5, 1)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['  foo bar foo', 'alpha beta gamma delta', '日本語 text ünï', '', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'last foo line here', 'x'])
call cursor(4, 7)
silent! execute "normal! \<C-V>f kd"
echo getline(1, '$') getcurpos()
call cursor(1, 2)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'tab\there\tx', 'alpha beta gamma delta', '  foo bar foo', '', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here'])
call cursor(4, 7)
silent! execute "normal! \<C-V>3l>"
echo getline(1, '$') getcurpos()
call cursor(2, 9)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'abcdefghijklmnopqrstuvwxyz', 'x', ''])
call cursor(3, 4)
silent! execute "normal! v0y"
echo getline(1, '$') getcurpos()
call cursor(4, 8)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', '  foo bar foo', 'last foo line here', 'tab\there\tx', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï'])
call cursor(7, 3)
silent! execute "normal! Vjl~"
echo getline(1, '$') getcurpos()
call cursor(7, 10)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', '', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'x', '  foo bar foo'])
call cursor(3, 3)
silent! execute "normal! \<C-V>2jhu"
echo getline(1, '$') getcurpos()
call cursor(5, 6)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'tab\there\tx', '', 'alpha beta gamma delta', 'last foo line here'])
call cursor(4, 2)
silent! execute "normal! \<C-V>e>"
echo getline(1, '$') getcurpos()
call cursor(2, 6)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'x', ''])
call cursor(1, 2)
silent! execute "normal! V3lj$~"
echo getline(1, '$') getcurpos()
call cursor(5, 10)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', '', 'x', 'alpha beta gamma delta'])
call cursor(3, 8)
silent! execute "normal! v2jhcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(5, 2)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', '日本語 text ünï', '  foo bar foo', 'x', 'last foo line here', ''])
call cursor(4, 4)
silent! execute "normal! vju"
echo getline(1, '$') getcurpos()
call cursor(5, 8)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', ''])
call cursor(1, 3)
silent! execute "normal! \<C-V>lu"
echo getline(1, '$') getcurpos()
call cursor(1, 9)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', '  foo bar foo', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'last foo line here'])
call cursor(6, 2)
silent! execute "normal! Vj2ju"
echo getline(1, '$') getcurpos()
call cursor(5, 7)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'tab\there\tx', 'alpha beta gamma delta', '日本語 text ünï', '  foo bar foo', 'last foo line here', '', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(8, 8)
silent! execute "normal! V02jh~"
echo getline(1, '$') getcurpos()
call cursor(7, 10)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', '  foo bar foo', '', '日本語 text ünï', 'last foo line here', 'tab\there\tx'])
call cursor(3, 3)
silent! execute "normal! \<C-V>l>"
echo getline(1, '$') getcurpos()
call cursor(3, 1)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', '  foo bar foo', 'x'])
call cursor(1, 3)
silent! execute "normal! \<C-V>k>"
echo getline(1, '$') getcurpos()
call cursor(1, 3)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '  foo bar foo', '', 'alpha beta gamma delta'])
call cursor(2, 4)
silent! execute "normal! \<C-V>2j>"
echo getline(1, '$') getcurpos()
call cursor(3, 6)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'x', '  foo bar foo', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here'])
call cursor(5, 8)
silent! execute "normal! \<C-V>3lku"
echo getline(1, '$') getcurpos()
call cursor(5, 5)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['日本語 text ünï', 'last foo line here', '', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'alpha beta gamma delta'])
call cursor(5, 3)
silent! execute "normal! Vl~"
echo getline(1, '$') getcurpos()
call cursor(1, 1)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'tab\there\tx', 'alpha beta gamma delta', '', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', '日本語 text ünï'])
call cursor(3, 5)
silent! execute "normal! \<C-V>2jhu"
echo getline(1, '$') getcurpos()
call cursor(2, 4)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['  foo bar foo', 'alpha beta gamma delta', '', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', '日本語 text ünï'])
call cursor(2, 5)
silent! execute "normal! v3ljy"
echo getline(1, '$') getcurpos()
call cursor(1, 8)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', '', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', '  foo bar foo'])
call cursor(2, 2)
silent! execute "normal! vld"
echo getline(1, '$') getcurpos()
call cursor(1, 4)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'tab\there\tx', 'last foo line here', '日本語 text ünï'])
call cursor(4, 7)
silent! execute "normal! v2jjl>"
echo getline(1, '$') getcurpos()
call cursor(2, 10)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'tab\there\tx', 'last foo line here', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(3, 7)
silent! execute "normal! \<C-V>lu"
echo getline(1, '$') getcurpos()
call cursor(3, 3)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['tab\there\tx', 'alpha beta gamma delta', '', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(3, 3)
silent! execute "normal! \<C-V>w3l>"
echo getline(1, '$') getcurpos()
call cursor(2, 9)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '日本語 text ünï', '', 'alpha beta gamma delta', 'x', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', '  foo bar foo'])
call cursor(6, 6)
silent! execute "normal! \<C-V>3lj0cX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(6, 2)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['日本語 text ünï', 'alpha beta gamma delta', '  foo bar foo', 'tab\there\tx', '', 'abcdefghijklmnopqrstuvwxyz', 'x'])
call cursor(7, 1)
silent! execute "normal! Vf ~"
echo getline(1, '$') getcurpos()
call cursor(2, 2)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '  foo bar foo', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(4, 8)
silent! execute "normal! \<C-V>jlju"
echo getline(1, '$') getcurpos()
call cursor(2, 7)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['tab\there\tx', 'last foo line here', '  foo bar foo', 'alpha beta gamma delta'])
call cursor(3, 3)
silent! execute "normal! v3l~"
echo getline(1, '$') getcurpos()
call cursor(2, 2)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', '', 'alpha beta gamma delta', 'x', 'tab\there\tx'])
call cursor(3, 3)
silent! execute "normal! \<C-V>2jhey"
echo getline(1, '$') getcurpos()
call cursor(5, 6)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'alpha beta gamma delta', 'x'])
call cursor(2, 1)
silent! execute "normal! V2je~"
echo getline(1, '$') getcurpos()
call cursor(2, 5)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['last foo line here', '日本語 text ünï', ''])
call cursor(2, 8)
silent! execute "normal! \<C-V>k~"
echo getline(1, '$') getcurpos()
call cursor(2, 3)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'last foo line here', '日本語 text ünï', '  foo bar foo', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(1, 2)
silent! execute "normal! v2jhjlu"
echo getline(1, '$') getcurpos()
call cursor(6, 6)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '', 'x'])
call cursor(3, 8)
silent! execute "normal! Vku"
echo getline(1, '$') getcurpos()
call cursor(3, 6)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '  foo bar foo', '日本語 text ünï', 'alpha beta gamma delta'])
call cursor(3, 3)
silent! execute "normal! \<C-V>jl>"
echo getline(1, '$') getcurpos()
call cursor(1, 8)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['  foo bar foo', 'tab\there\tx', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz', '', '日本語 text ünï'])
call cursor(6, 5)
silent! execute "normal! Vf $u"
echo getline(1, '$') getcurpos()
call cursor(4, 9)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', '日本語 text ünï', 'last foo line here', '', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(4, 8)
silent! execute "normal! \<C-V>e>"
echo getline(1, '$') getcurpos()
call cursor(1, 2)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['last foo line here', '  foo bar foo', '日本語 text ünï', 'x', 'alpha beta gamma delta', 'tab\there\tx'])
call cursor(5, 8)
silent! execute "normal! \<C-V>w>"
echo getline(1, '$') getcurpos()
call cursor(5, 5)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'last foo line here', 'x', '', 'alpha beta gamma delta'])
call cursor(6, 8)
silent! execute "normal! \<C-V>jl>"
echo getline(1, '$') getcurpos()
call cursor(2, 7)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', '  foo bar foo', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(2, 2)
silent! execute "normal! vl>"
echo getline(1, '$') getcurpos()
call cursor(3, 9)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'x', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', 'tab\there\tx'])
call cursor(3, 3)
silent! execute "normal! vj>"
echo getline(1, '$') getcurpos()
call cursor(4, 2)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'abcdefghijklmnopqrstuvwxyz', '', 'tab\there\tx', '日本語 text ünï', '  foo bar foo'])
call cursor(4, 4)
silent! execute "normal! V2jhd"
echo getline(1, '$') getcurpos()
call cursor(1, 6)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['x', 'tab\there\tx', '', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï'])
call cursor(3, 4)
silent! execute "normal! \<C-V>f >"
echo getline(1, '$') getcurpos()
call cursor(1, 7)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'alpha beta gamma delta', '日本語 text ünï', 'last foo line here'])
call cursor(1, 7)
silent! execute "normal! V2jhy"
echo getline(1, '$') getcurpos()
call cursor(3, 3)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '  foo bar foo', 'alpha beta gamma delta', '日本語 text ünï'])
call cursor(2, 7)
silent! execute "normal! Vk3lj~"
echo getline(1, '$') getcurpos()
call cursor(2, 1)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', ''])
call cursor(1, 4)
silent! execute "normal! \<C-V>jwcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(1, 7)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'x', 'last foo line here', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', '日本語 text ünï', ''])
call cursor(2, 7)
silent! execute "normal! \<C-V>jlf y"
echo getline(1, '$') getcurpos()
call cursor(5, 3)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['日本語 text ünï', '  foo bar foo', 'alpha beta gamma delta', 'last foo line here', '', 'x', 'tab\there\tx'])
call cursor(4, 8)
silent! execute "normal! \<C-V>k>"
echo getline(1, '$') getcurpos()
call cursor(2, 9)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'last foo line here', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', 'x'])
call cursor(1, 8)
silent! execute "normal! V2jhcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(3, 2)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'tab\there\tx', '  foo bar foo', 'x'])
call cursor(4, 1)
silent! execute "normal! \<C-V>3lj3ljy"
echo getline(1, '$') getcurpos()
call cursor(1, 8)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '日本語 text ünï', 'x', 'tab\there\tx'])
call cursor(1, 4)
silent! execute "normal! \<C-V>f u"
echo getline(1, '$') getcurpos()
call cursor(1, 6)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '  foo bar foo', 'alpha beta gamma delta'])
call cursor(3, 1)
silent! execute "normal! \<C-V>2jhw>"
echo getline(1, '$') getcurpos()
call cursor(3, 1)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'last foo line here', 'tab\there\tx', '日本語 text ünï'])
call cursor(1, 5)
silent! execute "normal! \<C-V>f f d"
echo getline(1, '$') getcurpos()
call cursor(4, 5)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '日本語 text ünï', 'x', '  foo bar foo', 'tab\there\tx', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', ''])
call cursor(2, 6)
silent! execute "normal! \<C-V>3lj2jh~"
echo getline(1, '$') getcurpos()
call cursor(3, 2)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['x', '', 'tab\there\tx', '  foo bar foo', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(3, 2)
silent! execute "normal! \<C-V>l0~"
echo getline(1, '$') getcurpos()
call cursor(6, 9)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', '', 'last foo line here'])
call cursor(3, 8)
silent! execute "normal! vjl2jhu"
echo getline(1, '$') getcurpos()
call cursor(3, 1)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', '', 'last foo line here'])
call cursor(1, 3)
silent! execute "normal! \<C-V>2jd"
echo getline(1, '$') getcurpos()
call cursor(3, 6)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'alpha beta gamma delta', 'last foo line here', '日本語 text ünï', 'tab\there\tx', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(7, 2)
silent! execute "normal! V3ljd"
echo getline(1, '$') getcurpos()
call cursor(6, 7)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'alpha beta gamma delta', '日本語 text ünï'])
call cursor(1, 4)
silent! execute "normal! \<C-V>f f d"
echo getline(1, '$') getcurpos()
call cursor(1, 8)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['', '  foo bar foo', 'last foo line here', '日本語 text ünï', 'alpha beta gamma delta', 'x', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(8, 2)
silent! execute "normal! \<C-V>kcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(6, 2)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'x', ''])
call cursor(4, 7)
silent! execute "normal! \<C-V>3ljl>"
echo getline(1, '$') getcurpos()
call cursor(2, 7)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'x', 'alpha beta gamma delta', '  foo bar foo', 'tab\there\tx', '', '日本語 text ünï'])
call cursor(7, 2)
silent! execute "normal! \<C-V>2jhf d"
echo getline(1, '$') getcurpos()
call cursor(6, 1)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', '  foo bar foo', 'alpha beta gamma delta'])
call cursor(2, 1)
silent! execute "normal! \<C-V>f ju"
echo getline(1, '$') getcurpos()
call cursor(2, 4)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'x', 'alpha beta gamma delta', '日本語 text ünï', '', 'last foo line here'])
call cursor(3, 1)
silent! execute "normal! vlky"
echo getline(1, '$') getcurpos()
call cursor(3, 5)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'x', 'abcdefghijklmnopqrstuvwxyz', '', '  foo bar foo'])
call cursor(2, 4)
silent! execute "normal! Vw2jh~"
echo getline(1, '$') getcurpos()
call cursor(3, 10)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['日本語 text ünï', '  foo bar foo', 'last foo line here', 'x', 'alpha beta gamma delta', '', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(2, 6)
silent! execute "normal! \<C-V>2jcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(8, 4)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma delta', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz', 'x'])
call cursor(5, 8)
silent! execute "normal! vjjlu"
echo getline(1, '$') getcurpos()
call cursor(5, 2)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'tab\there\tx', 'last foo line here', 'x'])
call cursor(1, 1)
silent! execute "normal! v3ljcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(2, 2)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'x', '  foo bar foo'])
call cursor(3, 1)
silent! execute "normal! \<C-V>lcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(2, 3)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', ''])
call cursor(3, 5)
silent! execute "normal! Vl2jh>"
echo getline(1, '$') getcurpos()
call cursor(2, 5)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '  foo bar foo', '', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', 'tab\there\tx', '日本語 text ünï'])
call cursor(2, 4)
silent! execute "normal! \<C-V>l$>"
echo getline(1, '$') getcurpos()
call cursor(7, 9)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['last foo line here', '', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'x', 'alpha beta gamma delta'])
call cursor(3, 7)
silent! execute "normal! \<C-V>lku"
echo getline(1, '$') getcurpos()
call cursor(2, 9)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['tab\there\tx', 'alpha beta gamma delta', 'x', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here'])
call cursor(1, 1)
silent! execute "normal! \<C-V>jl>"
echo getline(1, '$') getcurpos()
call cursor(5, 8)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', ''])
call cursor(3, 6)
silent! execute "normal! \<C-V>2jjlu"
echo getline(1, '$') getcurpos()
call cursor(2, 6)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'alpha beta gamma delta', 'last foo line here', '日本語 text ünï', '', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'tab\there\tx'])
call cursor(4, 8)
silent! execute "normal! \<C-V>3lu"
echo getline(1, '$') getcurpos()
call cursor(5, 10)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'x', 'last foo line here', 'alpha beta gamma delta', 'tab\there\tx', '  foo bar foo', ''])
call cursor(1, 2)
silent! execute "normal! \<C-V>2jhcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(4, 5)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'last foo line here', 'x', '日本語 text ünï', 'alpha beta gamma delta', 'tab\there\tx'])
call cursor(1, 1)
silent! execute "normal! vwly"
echo getline(1, '$') getcurpos()
call cursor(3, 3)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['x', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', 'alpha beta gamma delta'])
call cursor(2, 7)
silent! execute "normal! V2j3ld"
echo getline(1, '$') getcurpos()
call cursor(1, 3)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'alpha beta gamma delta', '', '日本語 text ünï'])
call cursor(5, 7)
silent! execute "normal! \<C-V>e>"
echo getline(1, '$') getcurpos()
call cursor(1, 8)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'last foo line here', '日本語 text ünï', '', 'x'])
call cursor(2, 6)
silent! execute "normal! \<C-V>3lju"
echo getline(1, '$') getcurpos()
call cursor(3, 1)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['', '日本語 text ünï', 'alpha beta gamma delta', '  foo bar foo', 'last foo line here'])
call cursor(2, 2)
silent! execute "normal! \<C-V>jy"
echo getline(1, '$') getcurpos()
call cursor(4, 9)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', 'tab\there\tx', 'x', '日本語 text ünï'])
call cursor(4, 5)
silent! execute "normal! vf jld"
echo getline(1, '$') getcurpos()
call cursor(4, 7)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'alpha beta gamma delta', 'x', '', 'tab\there\tx'])
call cursor(2, 3)
silent! execute "normal! v2ju"
echo getline(1, '$') getcurpos()
call cursor(3, 10)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['tab\there\tx', 'x', '日本語 text ünï', 'last foo line here', '', '  foo bar foo', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(4, 3)
silent! execute "normal! Vjl2jh>"
echo getline(1, '$') getcurpos()
call cursor(7, 10)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'alpha beta gamma delta', 'x', '', '日本語 text ünï', 'tab\there\tx'])
call cursor(6, 8)
silent! execute "normal! \<C-V>2jh2jhcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(6, 5)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'x', 'last foo line here', '日本語 text ünï'])
call cursor(3, 6)
silent! execute "normal! vkjlcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(1, 9)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'x', 'alpha beta gamma delta', '', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï'])
call cursor(5, 7)
silent! execute "normal! \<C-V>$d"
echo getline(1, '$') getcurpos()
call cursor(2, 5)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'last foo line here', '日本語 text ünï', '', 'x', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'tab\there\tx'])
call cursor(3, 2)
silent! execute "normal! \<C-V>k$u"
echo getline(1, '$') getcurpos()
call cursor(7, 8)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', '日本語 text ünï', 'tab\there\tx', 'alpha beta gamma delta', 'x', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', '  foo bar foo'])
call cursor(3, 8)
silent! execute "normal! Vld"
echo getline(1, '$') getcurpos()
call cursor(2, 2)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '  foo bar foo', 'tab\there\tx', 'alpha beta gamma delta', ''])
call cursor(4, 4)
silent! execute "normal! Vku"
echo getline(1, '$') getcurpos()
call cursor(3, 10)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['', 'alpha beta gamma delta', '日本語 text ünï'])
call cursor(3, 1)
silent! execute "normal! \<C-V>wku"
echo getline(1, '$') getcurpos()
call cursor(2, 7)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '', 'last foo line here', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', '  foo bar foo', 'x'])
call cursor(3, 5)
silent! execute "normal! vw~"
echo getline(1, '$') getcurpos()
call cursor(6, 10)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'x', '  foo bar foo'])
call cursor(3, 7)
silent! execute "normal! \<C-V>3l>"
echo getline(1, '$') getcurpos()
call cursor(3, 9)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'last foo line here', 'alpha beta gamma delta', '日本語 text ünï', '  foo bar foo'])
call cursor(4, 2)
silent! execute "normal! \<C-V>3l~"
echo getline(1, '$') getcurpos()
call cursor(4, 7)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'tab\there\tx', 'last foo line here', 'x'])
call cursor(3, 3)
silent! execute "normal! vwd"
echo getline(1, '$') getcurpos()
call cursor(3, 1)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', '', 'last foo line here', 'x', '  foo bar foo'])
call cursor(6, 6)
silent! execute "normal! \<C-V>k3lj~"
echo getline(1, '$') getcurpos()
call cursor(7, 10)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', '', 'x', 'last foo line here'])
call cursor(2, 8)
silent! execute "normal! \<C-V>$>"
echo getline(1, '$') getcurpos()
call cursor(1, 7)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '日本語 text ünï', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'tab\there\tx', '', 'x'])
call cursor(1, 5)
silent! execute "normal! \<C-V>w0d"
echo getline(1, '$') getcurpos()
call cursor(8, 3)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', '日本語 text ünï', 'tab\there\tx', 'x', '  foo bar foo', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(3, 3)
silent! execute "normal! \<C-V>0jl>"
echo getline(1, '$') getcurpos()
call cursor(6, 3)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta'])
call cursor(3, 6)
silent! execute "normal! Ve2jy"
echo getline(1, '$') getcurpos()
call cursor(3, 7)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'x', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo'])
call cursor(3, 4)
silent! execute "normal! \<C-V>0~"
echo getline(1, '$') getcurpos()
call cursor(1, 8)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', '日本語 text ünï', '', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(2, 2)
silent! execute "normal! \<C-V>$cX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(2, 9)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'last foo line here'])
call cursor(4, 5)
silent! execute "normal! v3ljl~"
echo getline(1, '$') getcurpos()
call cursor(2, 5)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', '', 'last foo line here', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', 'x', '  foo bar foo'])
call cursor(3, 3)
silent! execute "normal! \<C-V>2jcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(7, 10)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'abcdefghijklmnopqrstuvwxyz', '', '  foo bar foo', 'alpha beta gamma delta', 'tab\there\tx', 'x'])
call cursor(2, 3)
silent! execute "normal! Vkjly"
echo getline(1, '$') getcurpos()
call cursor(7, 5)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', '  foo bar foo'])
call cursor(3, 6)
silent! execute "normal! \<C-V>wcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(2, 9)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', '  foo bar foo', 'last foo line here', 'alpha beta gamma delta'])
call cursor(4, 5)
silent! execute "normal! \<C-V>0wd"
echo getline(1, '$') getcurpos()
call cursor(1, 1)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', '日本語 text ünï', 'tab\there\tx', '', '  foo bar foo'])
call cursor(3, 5)
silent! execute "normal! \<C-V>j3lju"
echo getline(1, '$') getcurpos()
call cursor(2, 7)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'alpha beta gamma delta', 'x', '  foo bar foo'])
call cursor(6, 8)
silent! execute "normal! \<C-V>$3lj>"
echo getline(1, '$') getcurpos()
call cursor(5, 8)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma delta', 'x', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx'])
call cursor(5, 7)
silent! execute "normal! \<C-V>$ly"
echo getline(1, '$') getcurpos()
call cursor(5, 4)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '  foo bar foo', '', 'alpha beta gamma delta'])
call cursor(3, 8)
silent! execute "normal! V0>"
echo getline(1, '$') getcurpos()
call cursor(1, 9)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta'])
call cursor(2, 4)
silent! execute "normal! v0~"
echo getline(1, '$') getcurpos()
call cursor(1, 2)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', ''])
call cursor(4, 8)
silent! execute "normal! V3l3lju"
echo getline(1, '$') getcurpos()
call cursor(2, 4)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta'])
call cursor(3, 2)
silent! execute "normal! \<C-V>wju"
echo getline(1, '$') getcurpos()
call cursor(4, 9)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'tab\there\tx', '  foo bar foo', '日本語 text ünï', '', 'x', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(1, 6)
silent! execute "normal! \<C-V>j0>"
echo getline(1, '$') getcurpos()
call cursor(6, 6)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'x', 'last foo line here', '日本語 text ünï', 'alpha beta gamma delta'])
call cursor(1, 4)
silent! execute "normal! \<C-V>2j0u"
echo getline(1, '$') getcurpos()
call cursor(4, 1)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'last foo line here', '日本語 text ünï', 'tab\there\tx', 'x', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(2, 1)
silent! execute "normal! \<C-V>l2jhd"
echo getline(1, '$') getcurpos()
call cursor(4, 6)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['日本語 text ünï', 'x', 'tab\there\tx', 'alpha beta gamma delta', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', '', 'last foo line here'])
call cursor(5, 7)
silent! execute "normal! v3l3lu"
echo getline(1, '$') getcurpos()
call cursor(8, 6)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', '  foo bar foo', 'last foo line here', 'x', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(4, 4)
silent! execute "normal! V3l~"
echo getline(1, '$') getcurpos()
call cursor(1, 10)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'last foo line here', '', 'alpha beta gamma delta', '  foo bar foo', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'x'])
call cursor(4, 7)
silent! execute "normal! \<C-V>$y"
echo getline(1, '$') getcurpos()
call cursor(5, 4)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', 'x', '  foo bar foo', 'last foo line here', '', 'alpha beta gamma delta', '日本語 text ünï'])
call cursor(1, 3)
silent! execute "normal! \<C-V>e>"
echo getline(1, '$') getcurpos()
call cursor(5, 10)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', '日本語 text ünï', 'last foo line here', 'tab\there\tx'])
call cursor(2, 4)
silent! execute "normal! \<C-V>$ku"
echo getline(1, '$') getcurpos()
call cursor(1, 1)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', '', 'x'])
call cursor(1, 3)
silent! execute "normal! \<C-V>kf d"
echo getline(1, '$') getcurpos()
call cursor(1, 3)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['', 'tab\there\tx', 'last foo line here'])
call cursor(1, 1)
silent! execute "normal! vf $>"
echo getline(1, '$') getcurpos()
call cursor(2, 3)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'alpha beta gamma delta', 'tab\there\tx', '  foo bar foo'])
call cursor(1, 8)
silent! execute "normal! v3lky"
echo getline(1, '$') getcurpos()
call cursor(1, 4)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['', '  foo bar foo', 'x', 'last foo line here'])
call cursor(3, 6)
silent! execute "normal! v3ljy"
echo getline(1, '$') getcurpos()
call cursor(2, 6)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï'])
call cursor(4, 7)
silent! execute "normal! V3l0y"
echo getline(1, '$') getcurpos()
call cursor(3, 7)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['x', '', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', 'tab\there\tx', 'last foo line here'])
call cursor(3, 1)
silent! execute "normal! V$~"
echo getline(1, '$') getcurpos()
call cursor(2, 5)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'tab\there\tx', 'x', '', 'alpha beta gamma delta', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here'])
call cursor(7, 1)
silent! execute "normal! V3lje>"
echo getline(1, '$') getcurpos()
call cursor(7, 2)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['tab\there\tx', 'alpha beta gamma delta', 'x', '  foo bar foo', '', 'last foo line here', '日本語 text ünï'])
call cursor(6, 7)
silent! execute "normal! \<C-V>j>"
echo getline(1, '$') getcurpos()
call cursor(1, 4)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['tab\there\tx', '', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(2, 3)
silent! execute "normal! v$~"
echo getline(1, '$') getcurpos()
call cursor(3, 1)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'x', 'alpha beta gamma delta', '', 'last foo line here'])
call cursor(1, 4)
silent! execute "normal! vl2jcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(1, 4)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', 'alpha beta gamma delta', 'x', '', '  foo bar foo', 'tab\there\tx', 'last foo line here'])
call cursor(7, 3)
silent! execute "normal! \<C-V>$$cX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(4, 4)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'x'])
call cursor(1, 7)
silent! execute "normal! vj3ljcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(2, 6)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'last foo line here', '', 'x', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', '  foo bar foo'])
call cursor(2, 1)
silent! execute "normal! \<C-V>00>"
echo getline(1, '$') getcurpos()
call cursor(4, 6)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'last foo line here', 'tab\there\tx', '', '日本語 text ünï', '  foo bar foo', 'x'])
call cursor(1, 2)
silent! execute "normal! \<C-V>00>"
echo getline(1, '$') getcurpos()
call cursor(5, 4)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['last foo line here', '日本語 text ünï', '  foo bar foo'])
call cursor(1, 3)
silent! execute "normal! \<C-V>f u"
echo getline(1, '$') getcurpos()
call cursor(2, 10)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'x', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta'])
call cursor(2, 2)
silent! execute "normal! Vjlu"
echo getline(1, '$') getcurpos()
call cursor(1, 6)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'tab\there\tx', 'x', 'last foo line here', '  foo bar foo'])
call cursor(5, 6)
silent! execute "normal! \<C-V>f y"
echo getline(1, '$') getcurpos()
call cursor(2, 7)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', '日本語 text ünï', ''])
call cursor(1, 7)
silent! execute "normal! vky"
echo getline(1, '$') getcurpos()
call cursor(2, 2)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', '  foo bar foo', '日本語 text ünï', 'x'])
call cursor(1, 7)
silent! execute "normal! \<C-V>2jhu"
echo getline(1, '$') getcurpos()
call cursor(1, 7)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['x', 'alpha beta gamma delta', '', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', '日本語 text ünï'])
call cursor(2, 6)
silent! execute "normal! Ved"
echo getline(1, '$') getcurpos()
call cursor(2, 5)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', '', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', '日本語 text ünï', 'alpha beta gamma delta'])
call cursor(2, 1)
silent! execute "normal! Vj~"
echo getline(1, '$') getcurpos()
call cursor(2, 3)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '日本語 text ünï', '', 'abcdefghijklmnopqrstuvwxyz', 'x', '  foo bar foo'])
call cursor(2, 4)
silent! execute "normal! \<C-V>wy"
echo getline(1, '$') getcurpos()
call cursor(4, 4)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'x', '  foo bar foo', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(2, 2)
silent! execute "normal! \<C-V>0>"
echo getline(1, '$') getcurpos()
call cursor(1, 1)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(2, 6)
silent! execute "normal! VjcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(2, 2)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['日本語 text ünï', '  foo bar foo', 'alpha beta gamma delta', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx'])
call cursor(6, 5)
silent! execute "normal! \<C-V>jld"
echo getline(1, '$') getcurpos()
call cursor(3, 3)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'alpha beta gamma delta', '  foo bar foo', 'tab\there\tx'])
call cursor(4, 8)
silent! execute "normal! Vjy"
echo getline(1, '$') getcurpos()
call cursor(2, 3)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', '', 'tab\there\tx'])
call cursor(1, 5)
silent! execute "normal! vw2jy"
echo getline(1, '$') getcurpos()
call cursor(2, 9)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'tab\there\tx', '', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', 'last foo line here'])
call cursor(1, 1)
silent! execute "normal! \<C-V>0l>"
echo getline(1, '$') getcurpos()
call cursor(6, 8)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'x', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo'])
call cursor(4, 4)
silent! execute "normal! v3ld"
echo getline(1, '$') getcurpos()
call cursor(1, 4)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', '  foo bar foo', 'x', 'tab\there\tx', 'last foo line here'])
call cursor(5, 2)
silent! execute "normal! \<C-V>ed"
echo getline(1, '$') getcurpos()
call cursor(2, 4)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', '', 'tab\there\tx'])
call cursor(3, 2)
silent! execute "normal! vf j~"
echo getline(1, '$') getcurpos()
call cursor(2, 8)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', '  foo bar foo', 'last foo line here'])
call cursor(3, 7)
silent! execute "normal! \<C-V>eu"
echo getline(1, '$') getcurpos()
call cursor(3, 8)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['', 'tab\there\tx', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', '  foo bar foo'])
call cursor(3, 7)
silent! execute "normal! \<C-V>2jhu"
echo getline(1, '$') getcurpos()
call cursor(2, 9)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'x', 'alpha beta gamma delta', '', '  foo bar foo'])
call cursor(5, 5)
silent! execute "normal! \<C-V>j3lcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(2, 5)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'x'])
call cursor(4, 8)
silent! execute "normal! \<C-V>lcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(3, 7)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', '  foo bar foo'])
call cursor(2, 6)
silent! execute "normal! vwf d"
echo getline(1, '$') getcurpos()
call cursor(5, 3)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', '日本語 text ünï', '', 'tab\there\tx'])
call cursor(3, 8)
silent! execute "normal! \<C-V>2jhy"
echo getline(1, '$') getcurpos()
call cursor(6, 2)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'last foo line here', '  foo bar foo', 'x', '日本語 text ünï', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(6, 5)
silent! execute "normal! \<C-V>eecX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(4, 7)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'x', 'last foo line here'])
call cursor(4, 1)
silent! execute "normal! \<C-V>3ljjlu"
echo getline(1, '$') getcurpos()
call cursor(4, 3)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', '  foo bar foo', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'last foo line here', 'alpha beta gamma delta', ''])
call cursor(8, 6)
silent! execute "normal! vjlf ~"
echo getline(1, '$') getcurpos()
call cursor(8, 1)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', '  foo bar foo', '日本語 text ünï', '', 'x'])
call cursor(3, 1)
silent! execute "normal! V$ecX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(8, 5)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['x', '日本語 text ünï', 'tab\there\tx'])
call cursor(2, 6)
silent! execute "normal! \<C-V>0f ~"
echo getline(1, '$') getcurpos()
call cursor(1, 6)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'alpha beta gamma delta', 'tab\there\tx', 'x', 'last foo line here', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(3, 6)
silent! execute "normal! Vl3l>"
echo getline(1, '$') getcurpos()
call cursor(4, 6)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '  foo bar foo', '日本語 text ünï', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(2, 1)
silent! execute "normal! \<C-V>3ljw>"
echo getline(1, '$') getcurpos()
call cursor(4, 8)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'x', '日本語 text ünï', '', 'last foo line here'])
call cursor(2, 4)
silent! execute "normal! vjljl~"
echo getline(1, '$') getcurpos()
call cursor(3, 8)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '日本語 text ünï', 'alpha beta gamma delta', '  foo bar foo', 'last foo line here', 'x', '', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(1, 2)
silent! execute "normal! v0y"
echo getline(1, '$') getcurpos()
call cursor(6, 7)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '日本語 text ünï', '', 'last foo line here', 'x', 'alpha beta gamma delta'])
call cursor(6, 3)
silent! execute "normal! \<C-V>lcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(6, 1)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '日本語 text ünï', '', 'alpha beta gamma delta'])
call cursor(4, 2)
silent! execute "normal! \<C-V>ly"
echo getline(1, '$') getcurpos()
call cursor(4, 7)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'x', '  foo bar foo', 'alpha beta gamma delta'])
call cursor(2, 8)
silent! execute "normal! \<C-V>3lje>"
echo getline(1, '$') getcurpos()
call cursor(4, 9)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'last foo line here', '', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(2, 7)
silent! execute "normal! \<C-V>2jhjld"
echo getline(1, '$') getcurpos()
call cursor(3, 2)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', '', 'last foo line here', '  foo bar foo'])
call cursor(1, 1)
silent! execute "normal! \<C-V>3lj~"
echo getline(1, '$') getcurpos()
call cursor(1, 6)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(1, 3)
silent! execute "normal! \<C-V>f >"
echo getline(1, '$') getcurpos()
call cursor(1, 1)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['', '日本語 text ünï', '  foo bar foo'])
call cursor(1, 5)
silent! execute "normal! vj$~"
echo getline(1, '$') getcurpos()
call cursor(3, 3)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['tab\there\tx', '日本語 text ünï', ''])
call cursor(2, 7)
silent! execute "normal! Ve~"
echo getline(1, '$') getcurpos()
call cursor(1, 4)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', '', 'x', 'alpha beta gamma delta', 'last foo line here'])
call cursor(2, 3)
silent! execute "normal! vjj>"
echo getline(1, '$') getcurpos()
call cursor(3, 1)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', '日本語 text ünï', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(1, 5)
silent! execute "normal! V0$~"
echo getline(1, '$') getcurpos()
call cursor(1, 1)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['tab\there\tx', 'alpha beta gamma delta', 'last foo line here', 'x', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(3, 8)
silent! execute "normal! \<C-V>jlcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(2, 3)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['last foo line here', '日本語 text ünï', 'tab\there\tx', '', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(2, 2)
silent! execute "normal! \<C-V>eu"
echo getline(1, '$') getcurpos()
call cursor(5, 10)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'last foo line here', 'alpha beta gamma delta'])
call cursor(4, 3)
silent! execute "normal! \<C-V>wwd"
echo getline(1, '$') getcurpos()
call cursor(4, 2)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '  foo bar foo', '', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', 'x'])
call cursor(6, 4)
silent! execute "normal! \<C-V>0$y"
echo getline(1, '$') getcurpos()
call cursor(3, 2)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', '', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', 'last foo line here', '  foo bar foo', 'tab\there\tx'])
call cursor(4, 5)
silent! execute "normal! \<C-V>ju"
echo getline(1, '$') getcurpos()
call cursor(6, 4)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['  foo bar foo', '日本語 text ünï', 'alpha beta gamma delta', 'last foo line here'])
call cursor(3, 7)
silent! execute "normal! \<C-V>f d"
echo getline(1, '$') getcurpos()
call cursor(2, 4)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'x', ''])
call cursor(1, 5)
silent! execute "normal! v3lf >"
echo getline(1, '$') getcurpos()
call cursor(2, 1)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', '  foo bar foo', '日本語 text ünï', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(4, 1)
silent! execute "normal! Vkjd"
echo getline(1, '$') getcurpos()
call cursor(2, 2)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['x', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', '  foo bar foo', '', 'last foo line here'])
call cursor(7, 8)
silent! execute "normal! V0~"
echo getline(1, '$') getcurpos()
call cursor(4, 9)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'last foo line here', '', 'tab\there\tx', '日本語 text ünï'])
call cursor(3, 8)
silent! execute "normal! \<C-V>2jh>"
echo getline(1, '$') getcurpos()
call cursor(2, 4)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'x'])
call cursor(1, 3)
silent! execute "normal! \<C-V>eeu"
echo getline(1, '$') getcurpos()
call cursor(3, 9)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['last foo line here', '', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo'])
call cursor(1, 7)
silent! execute "normal! \<C-V>2jhwcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(4, 2)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(1, 4)
silent! execute "normal! vj3l>"
echo getline(1, '$') getcurpos()
call cursor(1, 1)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'alpha beta gamma delta', '', 'last foo line here', '日本語 text ünï'])
call cursor(5, 2)
silent! execute "normal! \<C-V>ku"
echo getline(1, '$') getcurpos()
call cursor(2, 9)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', ''])
call cursor(1, 8)
silent! execute "normal! \<C-V>2j$~"
echo getline(1, '$') getcurpos()
call cursor(1, 7)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'alpha beta gamma delta', 'x'])
call cursor(1, 2)
silent! execute "normal! \<C-V>jl2jhu"
echo getline(1, '$') getcurpos()
call cursor(3, 1)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', ''])
call cursor(4, 8)
silent! execute "normal! Ve$d"
echo getline(1, '$') getcurpos()
call cursor(3, 10)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', '  foo bar foo', '', 'tab\there\tx'])
call cursor(1, 2)
silent! execute "normal! v0d"
echo getline(1, '$') getcurpos()
call cursor(2, 9)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'x', 'tab\there\tx'])
call cursor(3, 6)
silent! execute "normal! \<C-V>e>"
echo getline(1, '$') getcurpos()
call cursor(1, 10)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'last foo line here', '  foo bar foo', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(2, 7)
silent! execute "normal! \<C-V>$kd"
echo getline(1, '$') getcurpos()
call cursor(1, 3)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(2, 3)
silent! execute "normal! \<C-V>jcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(2, 2)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'x', '  foo bar foo', 'last foo line here', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', ''])
call cursor(6, 5)
silent! execute "normal! V3ljjl~"
echo getline(1, '$') getcurpos()
call cursor(7, 4)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', '', 'alpha beta gamma delta', '日本語 text ünï', 'last foo line here', 'tab\there\tx'])
call cursor(4, 2)
silent! execute "normal! V$y"
echo getline(1, '$') getcurpos()
call cursor(4, 9)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'last foo line here', '日本語 text ünï', '', '  foo bar foo'])
call cursor(1, 4)
silent! execute "normal! v0~"
echo getline(1, '$') getcurpos()
call cursor(4, 5)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['last foo line here', '  foo bar foo', 'alpha beta gamma delta', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', 'x'])
call cursor(3, 5)
silent! execute "normal! \<C-V>jl$u"
echo getline(1, '$') getcurpos()
call cursor(3, 6)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'last foo line here', 'x', 'alpha beta gamma delta', '  foo bar foo', '', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(6, 8)
silent! execute "normal! \<C-V>l$~"
echo getline(1, '$') getcurpos()
call cursor(7, 3)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'alpha beta gamma delta', 'last foo line here', '日本語 text ünï', 'x', '', 'tab\there\tx'])
call cursor(8, 2)
silent! execute "normal! Vely"
echo getline(1, '$') getcurpos()
call cursor(3, 8)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '', '日本語 text ünï', 'last foo line here', 'x'])
call cursor(2, 4)
silent! execute "normal! v$~"
echo getline(1, '$') getcurpos()
call cursor(2, 1)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'last foo line here', 'x', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', '', 'alpha beta gamma delta'])
call cursor(6, 1)
silent! execute "normal! V$eu"
echo getline(1, '$') getcurpos()
call cursor(6, 7)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'tab\there\tx', 'x'])
call cursor(4, 8)
silent! execute "normal! \<C-V>e~"
echo getline(1, '$') getcurpos()
call cursor(2, 4)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', '日本語 text ünï', 'x', '  foo bar foo'])
call cursor(4, 3)
silent! execute "normal! \<C-V>f u"
echo getline(1, '$') getcurpos()
call cursor(5, 7)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'alpha beta gamma delta', 'x', 'last foo line here'])
call cursor(1, 6)
silent! execute "normal! \<C-V>kd"
echo getline(1, '$') getcurpos()
call cursor(1, 1)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['日本語 text ünï', 'tab\there\tx', 'last foo line here'])
call cursor(1, 4)
silent! execute "normal! \<C-V>wjlcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(2, 2)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', '', '  foo bar foo'])
call cursor(3, 8)
silent! execute "normal! v$ey"
echo getline(1, '$') getcurpos()
call cursor(1, 3)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '', '  foo bar foo', '日本語 text ünï', 'x'])
call cursor(5, 7)
silent! execute "normal! v3lj3l~"
echo getline(1, '$') getcurpos()
call cursor(2, 10)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', '', 'tab\there\tx', '日本語 text ünï'])
call cursor(4, 5)
silent! execute "normal! \<C-V>2jhe~"
echo getline(1, '$') getcurpos()
call cursor(1, 3)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'last foo line here', 'tab\there\tx'])
call cursor(1, 5)
silent! execute "normal! \<C-V>f >"
echo getline(1, '$') getcurpos()
call cursor(3, 10)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['日本語 text ünï', '', 'x'])
call cursor(3, 7)
silent! execute "normal! \<C-V>0~"
echo getline(1, '$') getcurpos()
call cursor(3, 8)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', '日本語 text ünï', 'tab\there\tx'])
call cursor(1, 3)
silent! execute "normal! vl>"
echo getline(1, '$') getcurpos()
call cursor(2, 2)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', '日本語 text ünï', '  foo bar foo', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz', 'x'])
call cursor(5, 7)
silent! execute "normal! v2jh~"
echo getline(1, '$') getcurpos()
call cursor(4, 8)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'x', '日本語 text ünï', '', 'last foo line here', 'alpha beta gamma delta'])
call cursor(6, 6)
silent! execute "normal! vj>"
echo getline(1, '$') getcurpos()
call cursor(3, 1)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['x', '  foo bar foo', 'last foo line here', '日本語 text ünï'])
call cursor(3, 3)
silent! execute "normal! \<C-V>ju"
echo getline(1, '$') getcurpos()
call cursor(2, 2)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'alpha beta gamma delta', 'last foo line here', 'tab\there\tx', 'x', '日本語 text ünï'])
call cursor(8, 8)
silent! execute "normal! \<C-V>3lku"
echo getline(1, '$') getcurpos()
call cursor(2, 5)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'x', '日本語 text ünï', 'last foo line here'])
call cursor(2, 4)
silent! execute "normal! \<C-V>kcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(1, 7)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'x'])
call cursor(3, 2)
silent! execute "normal! \<C-V>3lj2jhcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(2, 9)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '  foo bar foo', 'x', 'alpha beta gamma delta', '', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(3, 8)
silent! execute "normal! v2jhcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(4, 8)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['x', 'alpha beta gamma delta', '  foo bar foo'])
call cursor(3, 1)
silent! execute "normal! \<C-V>2j>"
echo getline(1, '$') getcurpos()
call cursor(1, 8)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', 'x', 'last foo line here', '日本語 text ünï', '  foo bar foo'])
call cursor(5, 8)
silent! execute "normal! \<C-V>jl3lju"
echo getline(1, '$') getcurpos()
call cursor(3, 5)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['x', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'alpha beta gamma delta', 'last foo line here', '  foo bar foo'])
call cursor(4, 2)
silent! execute "normal! \<C-V>jcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(6, 5)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', '日本語 text ünï', 'tab\there\tx', 'x'])
call cursor(1, 8)
silent! execute "normal! v2j$>"
echo getline(1, '$') getcurpos()
call cursor(5, 10)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(2, 6)
silent! execute "normal! V02jcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(3, 4)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', '  foo bar foo', 'tab\there\tx', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(4, 4)
silent! execute "normal! v3l>"
echo getline(1, '$') getcurpos()
call cursor(1, 6)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', ''])
call cursor(2, 1)
silent! execute "normal! \<C-V>3lj0u"
echo getline(1, '$') getcurpos()
call cursor(1, 7)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['', '日本語 text ünï', 'x', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', 'tab\there\tx'])
call cursor(4, 2)
silent! execute "normal! \<C-V>l3l>"
echo getline(1, '$') getcurpos()
call cursor(1, 7)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', '  foo bar foo', 'tab\there\tx', '', 'x'])
call cursor(4, 2)
silent! execute "normal! \<C-V>$0d"
echo getline(1, '$') getcurpos()
call cursor(7, 1)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'x', '  foo bar foo', '', '日本語 text ünï', 'last foo line here', 'alpha beta gamma delta'])
call cursor(4, 3)
silent! execute "normal! \<C-V>wld"
echo getline(1, '$') getcurpos()
call cursor(5, 5)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', '  foo bar foo'])
call cursor(3, 7)
silent! execute "normal! \<C-V>jl~"
echo getline(1, '$') getcurpos()
call cursor(2, 1)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'last foo line here', 'alpha beta gamma delta', 'x'])
call cursor(3, 6)
silent! execute "normal! \<C-V>kku"
echo getline(1, '$') getcurpos()
call cursor(1, 7)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', '', 'last foo line here', 'x', 'tab\there\tx', '  foo bar foo', '日本語 text ünï'])
call cursor(7, 4)
silent! execute "normal! Vj>"
echo getline(1, '$') getcurpos()
call cursor(6, 5)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['tab\there\tx', '', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', 'x', 'alpha beta gamma delta', 'last foo line here'])
call cursor(7, 4)
silent! execute "normal! \<C-V>0d"
echo getline(1, '$') getcurpos()
call cursor(4, 6)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', '日本語 text ünï', 'last foo line here', 'x', 'abcdefghijklmnopqrstuvwxyz', '', '  foo bar foo', 'tab\there\tx'])
call cursor(6, 5)
silent! execute "normal! \<C-V>e0d"
echo getline(1, '$') getcurpos()
call cursor(2, 7)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['日本語 text ünï', 'x', 'alpha beta gamma delta', 'tab\there\tx', ''])
call cursor(5, 6)
silent! execute "normal! \<C-V>$y"
echo getline(1, '$') getcurpos()
call cursor(1, 1)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', '', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', 'x'])
call cursor(5, 2)
silent! execute "normal! \<C-V>f ~"
echo getline(1, '$') getcurpos()
call cursor(3, 3)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['last foo line here', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'x', 'tab\there\tx', 'alpha beta gamma delta', '日本語 text ünï', ''])
call cursor(4, 1)
silent! execute "normal! \<C-V>2jkcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(5, 3)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['last foo line here', '日本語 text ünï', 'x'])
call cursor(1, 5)
silent! execute "normal! \<C-V>3ljd"
echo getline(1, '$') getcurpos()
call cursor(1, 10)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['alpha beta gamma delta', '', 'last foo line here', '  foo bar foo', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx'])
call cursor(2, 8)
silent! execute "normal! \<C-V>2jld"
echo getline(1, '$') getcurpos()
call cursor(2, 9)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'tab\there\tx', '', '  foo bar foo', 'alpha beta gamma delta'])
call cursor(3, 5)
silent! execute "normal! \<C-V>f jd"
echo getline(1, '$') getcurpos()
call cursor(3, 9)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta'])
call cursor(3, 7)
silent! execute "normal! \<C-V>2jh2ju"
echo getline(1, '$') getcurpos()
call cursor(1, 4)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'last foo line here', 'x'])
call cursor(1, 4)
silent! execute "normal! \<C-V>w~"
echo getline(1, '$') getcurpos()
call cursor(2, 9)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '日本語 text ünï', 'alpha beta gamma delta', 'x', 'tab\there\tx', '  foo bar foo', ''])
call cursor(4, 8)
silent! execute "normal! \<C-V>3ljy"
echo getline(1, '$') getcurpos()
call cursor(1, 6)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', '日本語 text ünï', ''])
call cursor(2, 4)
silent! execute "normal! v2jhkd"
echo getline(1, '$') getcurpos()
call cursor(3, 8)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', '  foo bar foo', 'x', '日本語 text ünï', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(5, 2)
silent! execute "normal! \<C-V>2jjly"
echo getline(1, '$') getcurpos()
call cursor(3, 10)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['tab\there\tx', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', '', 'alpha beta gamma delta'])
call cursor(1, 7)
silent! execute "normal! \<C-V>jd"
echo getline(1, '$') getcurpos()
call cursor(5, 6)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'abcdefghijklmnopqrstuvwxyz', 'x', 'alpha beta gamma delta'])
call cursor(2, 3)
silent! execute "normal! \<C-V>2jhcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(4, 2)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', '日本語 text ünï', 'alpha beta gamma delta', 'tab\there\tx', '', 'x', '  foo bar foo'])
call cursor(5, 8)
silent! execute "normal! V2j$>"
echo getline(1, '$') getcurpos()
call cursor(1, 8)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'x', '  foo bar foo'])
call cursor(2, 4)
silent! execute "normal! \<C-V>3l3ljcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(2, 5)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'x'])
call cursor(1, 1)
silent! execute "normal! \<C-V>lf d"
echo getline(1, '$') getcurpos()
call cursor(1, 3)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'x', '日本語 text ünï', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', ''])
call cursor(2, 2)
silent! execute "normal! \<C-V>jl>"
echo getline(1, '$') getcurpos()
call cursor(3, 6)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', 'tab\there\tx', '  foo bar foo', 'last foo line here', 'alpha beta gamma delta'])
call cursor(5, 6)
silent! execute "normal! \<C-V>llu"
echo getline(1, '$') getcurpos()
call cursor(2, 8)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'last foo line here', '', '  foo bar foo'])
call cursor(1, 4)
silent! execute "normal! vku"
echo getline(1, '$') getcurpos()
call cursor(4, 1)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['  foo bar foo', 'x', '日本語 text ünï', 'tab\there\tx'])
call cursor(1, 4)
silent! execute "normal! \<C-V>f l~"
echo getline(1, '$') getcurpos()
call cursor(3, 7)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', '日本語 text ünï', '  foo bar foo', 'x', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx'])
call cursor(5, 5)
silent! execute "normal! \<C-V>jlcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(7, 10)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'last foo line here', '', '日本語 text ünï', 'tab\there\tx', 'x'])
call cursor(1, 8)
silent! execute "normal! \<C-V>key"
echo getline(1, '$') getcurpos()
call cursor(2, 5)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'last foo line here', '日本語 text ünï', 'x', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', ''])
call cursor(8, 8)
silent! execute "normal! \<C-V>3lj$u"
echo getline(1, '$') getcurpos()
call cursor(8, 8)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'x', 'alpha beta gamma delta'])
call cursor(2, 3)
silent! execute "normal! V2jh~"
echo getline(1, '$') getcurpos()
call cursor(1, 3)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'last foo line here', '  foo bar foo', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'x'])
call cursor(2, 4)
silent! execute "normal! \<C-V>f ~"
echo getline(1, '$') getcurpos()
call cursor(6, 4)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['日本語 text ünï', '', 'x'])
call cursor(3, 1)
silent! execute "normal! \<C-V>jy"
echo getline(1, '$') getcurpos()
call cursor(3, 8)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'last foo line here', '  foo bar foo', '日本語 text ünï', 'x'])
call cursor(6, 6)
silent! execute "normal! v2jhjlcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(1, 1)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here'])
call cursor(3, 7)
silent! execute "normal! \<C-V>2j>"
echo getline(1, '$') getcurpos()
call cursor(3, 9)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'x', 'alpha beta gamma delta', '  foo bar foo', 'last foo line here', ''])
call cursor(1, 5)
silent! execute "normal! \<C-V>w0>"
echo getline(1, '$') getcurpos()
call cursor(2, 1)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', '', 'x'])
call cursor(1, 2)
silent! execute "normal! V2jy"
echo getline(1, '$') getcurpos()
call cursor(1, 7)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'x', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', '  foo bar foo', '日本語 text ünï', ''])
call cursor(5, 4)
silent! execute "normal! \<C-V>wj>"
echo getline(1, '$') getcurpos()
call cursor(3, 5)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', 'x', 'last foo line here'])
call cursor(5, 1)
silent! execute "normal! ve2jh>"
echo getline(1, '$') getcurpos()
call cursor(5, 4)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'x', '', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(3, 7)
silent! execute "normal! \<C-V>2jh0~"
echo getline(1, '$') getcurpos()
call cursor(3, 8)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'x', 'alpha beta gamma delta', 'last foo line here', '  foo bar foo', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(3, 3)
silent! execute "normal! \<C-V>3lcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(7, 8)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', 'x', ''])
call cursor(1, 3)
silent! execute "normal! vl0~"
echo getline(1, '$') getcurpos()
call cursor(2, 10)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta'])
call cursor(4, 8)
silent! execute "normal! vf f y"
echo getline(1, '$') getcurpos()
call cursor(2, 7)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'last foo line here', '', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', 'x'])
call cursor(7, 5)
silent! execute "normal! v3lj3lu"
echo getline(1, '$') getcurpos()
call cursor(2, 4)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', '', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', '  foo bar foo', 'x', '日本語 text ünï'])
call cursor(3, 3)
silent! execute "normal! v2jhj>"
echo getline(1, '$') getcurpos()
call cursor(5, 9)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(1, 1)
silent! execute "normal! \<C-V>f lu"
echo getline(1, '$') getcurpos()
call cursor(1, 10)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma delta', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', 'x', '', '日本語 text ünï', 'last foo line here'])
call cursor(7, 8)
silent! execute "normal! V2jhy"
echo getline(1, '$') getcurpos()
call cursor(4, 3)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'last foo line here', 'tab\there\tx', 'alpha beta gamma delta'])
call cursor(3, 7)
silent! execute "normal! V3l>"
echo getline(1, '$') getcurpos()
call cursor(2, 4)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', '日本語 text ünï', 'alpha beta gamma delta'])
call cursor(3, 6)
silent! execute "normal! v0u"
echo getline(1, '$') getcurpos()
call cursor(2, 5)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', 'x', 'alpha beta gamma delta', ''])
call cursor(2, 6)
silent! execute "normal! vw>"
echo getline(1, '$') getcurpos()
call cursor(1, 5)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'last foo line here', 'tab\there\tx', 'alpha beta gamma delta', '日本語 text ünï'])
call cursor(2, 1)
silent! execute "normal! \<C-V>2jy"
echo getline(1, '$') getcurpos()
call cursor(3, 10)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'x', '', 'tab\there\tx', '日本語 text ünï', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(7, 4)
silent! execute "normal! V0u"
echo getline(1, '$') getcurpos()
call cursor(6, 8)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['tab\there\tx', '', 'x', '  foo bar foo', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(4, 4)
silent! execute "normal! \<C-V>3lje>"
echo getline(1, '$') getcurpos()
call cursor(2, 7)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['', 'last foo line here', '  foo bar foo', 'x', '日本語 text ünï', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(6, 2)
silent! execute "normal! v03lcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(2, 8)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['alpha beta gamma delta', 'tab\there\tx', '日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(2, 4)
silent! execute "normal! Vjld"
echo getline(1, '$') getcurpos()
call cursor(1, 7)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'tab\there\tx', '日本語 text ünï', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'x', 'last foo line here', ''])
call cursor(2, 4)
silent! execute "normal! \<C-V>2jhu"
echo getline(1, '$') getcurpos()
call cursor(5, 9)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'tab\there\tx', 'last foo line here', '', '日本語 text ünï', 'alpha beta gamma delta'])
call cursor(6, 5)
silent! execute "normal! Vljd"
echo getline(1, '$') getcurpos()
call cursor(1, 10)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['alpha beta gamma delta', 'last foo line here', ''])
call cursor(1, 4)
silent! execute "normal! vlu"
echo getline(1, '$') getcurpos()
call cursor(3, 7)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'last foo line here', '  foo bar foo', 'alpha beta gamma delta'])
call cursor(2, 3)
silent! execute "normal! \<C-V>3ly"
echo getline(1, '$') getcurpos()
call cursor(2, 2)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'tab\there\tx', '', 'x', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta'])
call cursor(6, 1)
silent! execute "normal! \<C-V>2jhf y"
echo getline(1, '$') getcurpos()
call cursor(4, 4)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'last foo line here', 'tab\there\tx', '日本語 text ünï'])
call cursor(4, 2)
silent! execute "normal! v3lwy"
echo getline(1, '$') getcurpos()
call cursor(4, 6)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['', 'x', '日本語 text ünï', 'tab\there\tx'])
call cursor(2, 1)
silent! execute "normal! v3lcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(4, 6)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', '日本語 text ünï', 'tab\there\tx', '', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', 'x'])
call cursor(8, 4)
silent! execute "normal! \<C-V>l~"
echo getline(1, '$') getcurpos()
call cursor(1, 7)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'last foo line here', 'x'])
call cursor(3, 5)
silent! execute "normal! V2jd"
echo getline(1, '$') getcurpos()
call cursor(1, 4)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['日本語 text ünï', '  foo bar foo', 'tab\there\tx', 'alpha beta gamma delta'])
call cursor(1, 7)
silent! execute "normal! vf ~"
echo getline(1, '$') getcurpos()
call cursor(4, 4)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'x', 'tab\there\tx', 'last foo line here', '', 'alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï'])
call cursor(8, 1)
silent! execute "normal! \<C-V>3ljcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(1, 1)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', 'x', '  foo bar foo'])
call cursor(2, 3)
silent! execute "normal! V2ju"
echo getline(1, '$') getcurpos()
call cursor(2, 10)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', '', '日本語 text ünï', 'last foo line here', 'x', '  foo bar foo', 'tab\there\tx'])
call cursor(6, 6)
silent! execute "normal! \<C-V>f d"
echo getline(1, '$') getcurpos()
call cursor(8, 6)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', 'x'])
call cursor(1, 5)
silent! execute "normal! \<C-V>ljl~"
echo getline(1, '$') getcurpos()
call cursor(1, 10)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['日本語 text ünï', 'alpha beta gamma delta', 'x'])
call cursor(3, 1)
silent! execute "normal! \<C-V>l~"
echo getline(1, '$') getcurpos()
call cursor(3, 7)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', '', 'alpha beta gamma delta', '  foo bar foo', 'tab\there\tx', '日本語 text ünï', 'x', 'last foo line here'])
call cursor(1, 8)
silent! execute "normal! \<C-V>j3l>"
echo getline(1, '$') getcurpos()
call cursor(5, 3)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', '日本語 text ünï', '', '  foo bar foo'])
call cursor(3, 5)
silent! execute "normal! \<C-V>j0>"
echo getline(1, '$') getcurpos()
call cursor(1, 3)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['', 'last foo line here', 'x'])
call cursor(3, 4)
silent! execute "normal! Ve3lcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(1, 6)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', '日本語 text ünï', '', 'last foo line here', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', 'x'])
call cursor(4, 2)
silent! execute "normal! \<C-V>3lj~"
echo getline(1, '$') getcurpos()
call cursor(1, 3)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['alpha beta gamma delta', '', 'x'])
call cursor(3, 3)
silent! execute "normal! \<C-V>f ~"
echo getline(1, '$') getcurpos()
call cursor(3, 10)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'x', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', '', '日本語 text ünï'])
call cursor(5, 3)
silent! execute "normal! \<C-V>jld"
echo getline(1, '$') getcurpos()
call cursor(3, 9)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'x', '', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx'])
call cursor(2, 7)
silent! execute "normal! \<C-V>we~"
echo getline(1, '$') getcurpos()
call cursor(2, 9)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'alpha beta gamma delta', 'last foo line here', '日本語 text ünï'])
call cursor(5, 2)
silent! execute "normal! \<C-V>3lju"
echo getline(1, '$') getcurpos()
call cursor(4, 7)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', '  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', 'last foo line here', 'alpha beta gamma delta'])
call cursor(4, 3)
silent! execute "normal! \<C-V>2ju"
echo getline(1, '$') getcurpos()
call cursor(4, 5)
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['tab\there\tx', '日本語 text ünï', '  foo bar foo', 'alpha beta gamma delta', '', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(5, 1)
silent! execute "normal! \<C-V>3lj>"
echo getline(1, '$') getcurpos()
call cursor(4, 5)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['last foo line here', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', '  foo bar foo', '', 'tab\there\tx', 'alpha beta gamma delta', 'x'])
call cursor(5, 4)
silent! execute "normal! v3lj~"
echo getline(1, '$') getcurpos()
call cursor(4, 6)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma delta', 'tab\there\tx', ''])
call cursor(4, 4)
silent! execute "normal! \<C-V>0u"
echo getline(1, '$') getcurpos()
call cursor(4, 8)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['tab\there\tx', 'alpha beta gamma delta', 'last foo line here', '  foo bar foo'])
call cursor(4, 5)
silent! execute "normal! V$y"
echo getline(1, '$') getcurpos()
call cursor(2, 2)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'last foo line here', '  foo bar foo', 'tab\there\tx', '', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', 'alpha beta gamma delta'])
call cursor(4, 2)
silent! execute "normal! \<C-V>$d"
echo getline(1, '$') getcurpos()
call cursor(6, 6)
silent! execute "normal! 2\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', '日本語 text ünï', 'tab\there\tx', 'last foo line here', 'x', 'abcdefghijklmnopqrstuvwxyz', '  foo bar foo', ''])
call cursor(8, 8)
silent! execute "normal! \<C-V>2jhy"
echo getline(1, '$') getcurpos()
call cursor(2, 5)
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['', 'x', '日本語 text ünï', 'alpha beta gamma delta'])
call cursor(4, 1)
silent! execute "normal! \<C-V>f 3ljcX\<Esc>"
echo getline(1, '$') getcurpos()
call cursor(3, 2)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 3\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['x', 'tab\there\tx', '日本語 text ünï', '', 'last foo line here', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(5, 3)
silent! execute "normal! \<C-V>jl>"
echo getline(1, '$') getcurpos()
call cursor(2, 7)
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'x', 'alpha beta gamma delta', '日本語 text ünï'])
call cursor(1, 3)
silent! execute "normal! \<C-V>02jhy"
echo getline(1, '$') getcurpos()
call cursor(2, 4)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['alpha beta gamma delta', '', 'last foo line here'])
call cursor(1, 6)
silent! execute "normal! Vf d"
echo getline(1, '$') getcurpos()
call cursor(1, 10)
silent! execute "normal! 3v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! y"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1\<C-V>"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['tab\there\tx', 'abcdefghijklmnopqrstuvwxyz', ''])
call cursor(1, 7)
silent! execute "normal! \<C-V>2jhu"
echo getline(1, '$') getcurpos()
call cursor(1, 6)
silent! execute "normal! 3V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma delta', 'tab\there\tx', 'abcdefghijklmnopqrstuvwxyz'])
call cursor(2, 4)
silent! execute "normal! \<C-V>$3lj~"
echo getline(1, '$') getcurpos()
call cursor(1, 6)
silent! execute "normal! 2V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', '日本語 text ünï', 'last foo line here', '', 'x', '  foo bar foo'])
call cursor(4, 1)
silent! execute "normal! \<C-V>eu"
echo getline(1, '$') getcurpos()
call cursor(5, 5)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['last foo line here', '日本語 text ünï', 'x'])
call cursor(2, 7)
silent! execute "normal! \<C-V>lf >"
echo getline(1, '$') getcurpos()
call cursor(2, 7)
silent! execute "normal! 1V"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['  foo bar foo', 'abcdefghijklmnopqrstuvwxyz', '', 'tab\there\tx'])
call cursor(3, 6)
silent! execute "normal! \<C-V>j>"
echo getline(1, '$') getcurpos()
call cursor(4, 4)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['alpha beta gamma delta', 'abcdefghijklmnopqrstuvwxyz', '日本語 text ünï', '', 'last foo line here', 'x', '  foo bar foo', 'tab\there\tx'])
call cursor(7, 2)
silent! execute "normal! \<C-V>ljly"
echo getline(1, '$') getcurpos()
call cursor(7, 3)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
silent! execute "normal! 2v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
"---
set report=0
call setline(1, ['abcdefghijklmnopqrstuvwxyz', '  foo bar foo', '', '日本語 text ünï', 'last foo line here'])
call cursor(2, 4)
silent! execute "normal! \<C-V>2jlu"
echo getline(1, '$') getcurpos()
call cursor(3, 8)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>"
echo getline(1, '$') getcurpos()
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! \<Esc>j"
echo getline(1, '$') getcurpos()
"---
set report=0 selection=exclusive
call setline(1, ['日本語 text ünï', 'abcdefghijklmnopqrstuvwxyz', 'tab\there\tx', 'last foo line here', 'alpha beta gamma delta', 'x', ''])
call cursor(2, 4)
silent! execute "normal! \<C-V>$~"
echo getline(1, '$') getcurpos()
call cursor(4, 7)
silent! execute "normal! 1v"
echo mode() getpos('v') getcurpos()
silent! execute "normal! d"
echo getline(1, '$') getcurpos()
