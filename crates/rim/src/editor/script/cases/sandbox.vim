function T(cmd)
  try
    execute a:cmd
  catch
    echo v:exception
  endtry
endfunction
for e in ["execute('echo 1')", "feedkeys('x')", "delete('/nonexistent/x')", "mkdir('/nonexistent/x')", "writefile([], '/nonexistent/x')", "setbufvar(1, 'x', 1)", "setbufvar(1, '&sw', 1)", "system('true')", "systemlist('true')", "mapset('n', 0, {})", "nvim_get_commands({})", "nvim_eval_statusline('x', {})", "nvim_create_user_command('Xx', 'echo', {})", "fullcommand('s')", "setline(1, 'x')", "append(0, 'x')", "getline(1)", "strlen('abc')"]
  call T('sandbox let g:r = ' . e)
  echo e string(get(g:, 'r', 'unset'))
  unlet! g:r
endfor
"---
function T(cmd)
  try
    execute a:cmd
  catch
    echo v:exception
  endtry
endfunction
call T('sandbox let $RIM_SANDBOX_X = 1')
echo exists('$RIM_SANDBOX_X')
call T('sandbox let v:errmsg = "e"')
echo v:errmsg
call T('sandbox let v:count = 1')
call T('sandbox let v:searchforward = 0')
call T('sandbox let v:hlsearch = 0')
call T('sandbox let g:x = 1')
echo get(g:, 'x')
call T('sandbox set shell=sh')
call T('sandbox set shell?')
call T('sandbox set sw=3')
echo &sw
call T('sandbox setlocal verbosefile=x')
call T('sandbox let &shell = "sh"')
call T('sandbox let &l:sw = 4')
echo &sw
call T('sandbox echo &shell == &shell')
"---
function T(cmd)
  try
    execute a:cmd
  catch
    echo v:exception
  endtry
endfunction
call setline(1, ['one', 'two'])
call T('sandbox wincmd w')
call T('sandbox normal! ix')
call T('sandbox normal! dd')
call T('sandbox normal! u')
call T('sandbox delete')
call T('sandbox 1')
call T('sandbox echo 1 | echo 2')
command Foo echo 'foo'
call T('sandbox Foo')
call T('sandbox sandbox echo 3')
call T('sandbox silent echo 4')
call T('sandbox !true')
call T('sandbox execute "echo 5"')
call T('sandbox if 1 | echo 6 | endif')
call T('sandbox enew')
call T('sandbox split')
call T('sandbox command Bar echo')
call T('sandbox nnoremap a b')
call T('sandbox let x = [1, 2] | echo x')
call T('sandbox call setline(1, "z")')
call T('sandbox global/one/echo "g"')
call T('sandbox 2print')
echo getline(1, '$')
"---
function T(cmd)
  try
    execute a:cmd
  catch
    echo v:exception
  endtry
endfunction
call setline(1, 'a')
sandbox function G()
  echo 'in G'
  call setline(1, 'y')
  echo 'after'
endfunction
call T('call G()')
call G()
echo getline(1)
sandbox let L = {-> setline(1, 'q')}
call T('call L()')
let M = {-> setline(1, 'm')}
call T('sandbox call M()')
call M()
echo getline(1)
function H()
  sandbox return setline(1, 'h')
endfunction
call T('call H()')
