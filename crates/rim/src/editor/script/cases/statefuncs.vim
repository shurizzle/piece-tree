echo state() eventhandler() reg_executing()
"---
echo 'x'
echo 'y'
echo state()
"---
autocmd User Foo echo state() state('x') state('m')
doautocmd User Foo
"---
let @a = ":echo reg_executing() state()\r"
normal @a
"---
let @a = ":echo reg_executing()\r"
let @b = "@a:echo reg_executing()\r"
normal @b
echo reg_executing()
"---
nnoremap <expr> Q execute('echo state()')
normal Q
"---
nnoremap Q <Cmd>echo state() reg_executing()<CR>
normal Qx
"---
let @a = "Q"
nnoremap Q <Cmd>echo state() reg_executing()<CR>
normal @a
"---
call feedkeys(":echo state()\r", 'x')
"---
echo state('')
echo state('xyzS')
"---
echo submatch(0) submatch(1, 1) submatch(9) 
"---
echo submatch(10)
"---
echo submatch(-1)
"---
echo submatch('x')
"---
echo submatch([])
"---
echo submatch(0, [])
"---
let @a = "abc"
echo getreginfo('a')->items()->sort()
"---
call setreg('b', ['x', 'y'], 'b3')
echo getreginfo('b')->items()->sort()
"---
let @a = "abc"
echo getreginfo()->items()->sort()
"---
call setreg('a', "x\ny\n")
normal "ayy
echo getreginfo('"')->items()->sort() getreginfo('@')->items()->sort()
"---
echo getreginfo('z')->items()->sort()
"---
echo getreginfo('#')->items()->sort() getreginfo('%')
"---
echo getreginfo('=')->items()->sort() getreginfo(':')->items()->sort()
"---
echo getreginfo('?')
"---
echo getreginfo('ab')
"---
echo getreginfo([])
"---
echo getreginfo('_')->items()->sort()
"---
call setreg('-', 'q')
echo getreginfo('-')->items()->sort()
"---
nnoremap <expr> Q eventhandler() ? 'ix<Esc>' : 'iy<Esc>'
normal Q
echo getline(1) eventhandler()
"---
inoreabbrev <expr> ab eventhandler() ? 'one' : 'two'
normal iab 
echo getline(1)
"---
let @q = ":let g:r = reg_executing()\r"
normal @q
echo g:r reg_executing()
"---
let @q = ":let g:r = reg_executing()\r"
normal @q@@
echo g:r
"---
let @q = ":let g:r = state()\r"
normal @q
echo g:r
"---
nnoremap Q <Cmd>let g:r = state()<CR>
normal dQ
echo g:r
"---
nnoremap Q <Cmd>let g:r = state()<CR>
normal 2Q
echo g:r
"---
nnoremap Q <Cmd>let g:r = state()<CR>
normal "aQ
echo g:r
"---
echo state([])
"---
echo state(1) state('S') state('mosxSac')
"---
autocmd SafeState * let g:r = get(g:, 'r', '') .. state()
echo get(g:, 'r', 'none')
"---
echo expandcmd('echo %')
"---
edit foo.txt
echo expandcmd('edit %:r.bak #')
"---
echo expandcmd('echo #')
"---
echo expandcmd('echo #', #{errmsg: v:true})
"---
echo expandcmd('echo #', #{errmsg: 1})
"---
echo expandcmd('echo #', #{errmsg: 0})
"---
echo expandcmd('echo #', [])
"---
echo expandcmd('echo <cword>')
"---
call setline(1, 'hello world')
echo expandcmd('grep <cword> <cWORD>')
"---
let $FOO = 'bar'
echo expandcmd('echo $FOO ~/x')
"---
echo expandcmd('echo \%')
"---
edit a\ b.txt
echo expandcmd('e %')
"---
echo expandcmd([])
"---
echo expandcmd('')
"---
echo expandcmd('echo <sfile>:t')
"---
function F()
  return expandcmd('<sfile> <stack>')
endfunction
echo F()
"---
echo len(getscriptinfo()) getscriptinfo()->map({_, v -> [fnamemodify(v.name, ':t'), v.sid, v.version, v.autoload]})
"---
let s:x = 1
function s:G()
endfunction
function H()
endfunction
let i = getscriptinfo(#{sid: 1})
echo len(i) fnamemodify(i[0].name, ':t') i[0].variables sort(i[0].functions)->map({_, v -> v =~ '^<SNR>' ? 'S' .. v[stridx(v, '_'):] : v})
"---
echo getscriptinfo(#{sid: 0})
"---
echo getscriptinfo(#{sid: -3})
"---
echo getscriptinfo(#{sid: 99})
"---
echo getscriptinfo(#{sid: 'x'})
"---
echo getscriptinfo(#{sid: []})
"---
echo getscriptinfo([])
"---
echo getscriptinfo(#{name: 'case'})->len() getscriptinfo(#{name: 'nomatch'})->len()
"---
echo getscriptinfo(#{})->len()
"---
echo getstacktrace()->map({_, v -> [v.lnum, fnamemodify(v.filepath, ':t'), sort(keys(v))]})
"---
function F()
  return getstacktrace()
endfunction
echo F()->map({_, v -> [v.lnum, fnamemodify(v.filepath, ':t'), sort(keys(v)), string(get(v, 'funcref', ''))]})
"---
function F()
  return G()
endfunction
function G()
  return getstacktrace()
endfunction
echo F()->map({_, v -> [v.lnum, fnamemodify(v.filepath, ':t'), string(get(v, 'funcref', ''))]})
"---
autocmd User Foo let g:r = getstacktrace()
doautocmd User Foo
echo g:r->map({_, v -> [v.lnum, fnamemodify(v.filepath, ':t'), get(v, 'event', '')]})
"---
let F = {-> getstacktrace()}
echo F()->map({_, v -> [v.lnum, fnamemodify(v.filepath, ':t'), sort(keys(v))]})
"---
let d = {}
function d.f() dict
  return getstacktrace()
endfunction
echo d.f()->map({_, v -> [v.lnum, sort(keys(v))]})
"---
execute "echo getstacktrace()->map({_, v -> v.lnum})"
"---
echo getreginfo('a', 1)
"---
call setreg('a', 'x', 'l')
echo getreginfo('A')->items()->sort()
"---
normal! ix
normal! dd
echo getreginfo()->items()->sort() getreginfo('1')->items()->sort() getreginfo('-')->items()->sort()
"---
call setline(1, 'word')
normal! yiw
echo getreginfo('0')->items()->sort() getreginfo('"')->items()->sort()
"---
call setreg('=', '1 + 2')
echo getreginfo('=')->items()->sort()
"---
echo getreginfo('.')->items()->sort() getreginfo('/')->items()->sort()
"---
call setline(1, 'abc')
/b
echo getreginfo('/')->items()->sort()
"---
normal! iabc
echo getreginfo('.')->items()->sort()
"---
edit foo.txt
echo getreginfo('%')->items()->sort()