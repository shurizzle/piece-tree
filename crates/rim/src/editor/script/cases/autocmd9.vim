autocmd InsertEnter * echo 'InsertEnter' v:insertmode string(v:char) line('.') col('.') mode()
autocmd InsertLeavePre * echo 'InsertLeavePre' mode() getline('.')
autocmd InsertLeave * echo 'InsertLeave' mode() getline('.') col('.')
autocmd InsertChange * echo 'InsertChange' v:insertmode mode()
autocmd InsertCharPre * echo 'InsertCharPre' string(v:char) mode()
autocmd ModeChanged * echo 'ModeChanged' expand('<amatch>') v:event.old_mode v:event.new_mode
call setline(1, ['one two', 'three'])
normal! iab
echo getline(1)
normal! Ax
normal! Rzz
execute "normal! ia\<Insert>b\<Insert>c\<Esc>"
normal! oline
normal! v
normal! vjy
normal! V
execute "normal! \<C-V>"
normal! dw
normal! d
normal! rx
normal! cwnew
normal! 3ia
execute "normal! i\<C-O>x\<Esc>"
execute "normal! a\<C-C>"
"---
call setline(1, ['one two', 'three'])
autocmd InsertCharPre * if v:char == 'a' | let v:char = 'A' | endif
autocmd InsertCharPre * echo 'pre' v:char
normal! iabc
echo getline(1)
"---
call setline(1, ['one two', 'three'])
autocmd InsertEnter * call cursor(2, 2)
normal! ix
echo getline(1, '$') col('.')
"---
call setline(1, ['one two', 'three'])
autocmd InsertEnter * call cursor(2, 2) | let v:char = 'x'
normal! iy
echo getline(1, '$') col('.')
"---
call setline(1, ['one two', 'three'])
autocmd ModeChanged *:i echo 'to insert' v:event.old_mode
autocmd ModeChanged i:* echo 'from insert' v:event.new_mode
autocmd ModeChanged [vV\x16]:* echo 'from visual' v:event.old_mode
normal! ix
normal! vy
execute "normal! \<C-V>y"
