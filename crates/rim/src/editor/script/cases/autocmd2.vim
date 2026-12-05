autocmd CmdUndefined Hello command Hello echo 'hello' expand('<amatch>') expand('<afile>')
Hello
Hello
Bye
autocmd CmdUndefined * echo 'undefined' expand('<amatch>')
Bye
Bye2x
5Bye
if 0
  Never
endif
"---
autocmd FuncUndefined Load* exe 'function ' .. expand('<amatch>') .. "()\nreturn 'loaded'\nendfunction"
echo LoadMe()
echo LoadMe()
echo Other()
autocmd FuncUndefined * echo 'fu' expand('<amatch>')
echo Missing()
"---
autocmd CmdUndefined X echo 'x' | call Nosuch()
X
"---
function F(a)
  autocmd User A echo exists('a:a') exists('l:a')
  doautocmd User A
endfunction
call F(1)
autocmd User B echo expand('<stack>')
function H()
  doautocmd User B
endfunction
call H()
