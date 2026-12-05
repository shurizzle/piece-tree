function Show()
  echo v:event.operator v:event.regname v:event.regtype v:event.inclusive v:event.visual string(v:event.regcontents)
endfunction
autocmd TextYankPost * call Show()
function Reset()
  %delete _
  call setline(1, ['one two three', 'four five', 'six', 'seven'])
  normal! gg0
endfunction
call Reset()
normal! yw
normal! "ayiw
normal! "Ayy
normal! yy
normal! 2yy
normal! dw
normal! "_dw
normal! dd
normal! cwX
normal! y$
normal! ye
normal! vjy
normal! Vy
normal! v$y
execute "normal! \<C-V>jly"
execute "normal! \<C-V>jld"
call Reset()
normal! yl
normal! x
normal! "+yy
normal! "-yy
1yank
2,3delete b
call Reset()
1yank _
normal! d/five
call Reset()
normal! jd(
call Reset()
normal! yyp
normal! "3yy
"---
call setline(1, ['one two', 'three'])
let g:saved = {}
autocmd TextYankPost * let g:saved = v:event | echo sort(keys(v:event))
normal! yy
echo g:saved
"---
call setline(1, ['one two', 'three'])
autocmd TextYankPost * try | let v:event.operator = 'x' | catch | echo v:exception | endtry
normal! yy
"---
call setline(1, ['one two', 'three'])
autocmd TextYankPost * try | call add(v:event.regcontents, 'x') | catch | echo v:exception | endtry
normal! yy
"---
call setline(1, ['one two', 'three'])
autocmd TextYankPost * try | call remove(v:event, 'operator') | catch | echo v:exception | endtry
normal! yy
"---
call setline(1, ['one two', 'three'])
autocmd TextYankPost * try | call setline(1, 'changed') | catch | echo v:exception | endtry
normal! yy
echo getline(1)
"---
call setline(1, ['one two', 'three'])
autocmd TextYankPost * normal! yw
autocmd TextYankPost * echo 'once' v:event.operator
normal! yy
echo getreg('0')
"---
call setline(1, ['one two', 'three'])
set selection=exclusive
autocmd TextYankPost * echo v:event.inclusive string(v:event.regcontents)
normal! vly
normal! Vy
execute "normal! \<C-V>jly"
"---
call setline(1, ['one two', 'three'])
autocmd TextYankPost * echo v:event.inclusive string(v:event.regcontents)
normal! yj
normal! dvj
normal! yvj
