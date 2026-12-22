set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call Say('edit nofile')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call Say('edit nodir/nofile')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call Say('edit nodir/a/b')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call mkdir('d')
call Say('edit d')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call Say('edit! nofile')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call Say('enew')
call Say('edit nofile2')
call Say('edit nofile')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call Say('split nofile')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call Say('new')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call Say('view nofile')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call Say('sview nofile')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
set shortmess+=l
call Say('edit nofile')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
set shortmess+=r
call Say('edit nofile')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
set shortmess+=F
call Say('edit nofile')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
silent call Say('edit nofile')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A790A, 'a', 'b')
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A79, 'a', 'b')
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z, 'a', 'b')
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z0A, 'a', 'b')
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z78, 'a', 'b')
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A790A, 'a', 'b')
set shortmess+=l
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A79, 'a', 'b')
set shortmess+=l
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A, 'a', 'b')
set shortmess+=l
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A, 'a', 'b')
call setfperm('a', 'r--------')
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A, 'a', 'b')
call setfperm('a', 'r--------')
set shortmess+=r
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z78, 'a', 'b')
call setfperm('a', 'r--------')
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A, 'a', 'b')
call Say('view a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A, 'a', 'b')
set readonly
call Say('edit! a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780D0A790D0A, 'a', 'b')
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780D0A790D0A, 'a', 'b')
set shortmess+=l
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780D0A, 'a', 'b')
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z0D0A, 'a', 'b')
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780D0A790D0A, 'a', 'b')
set fileformat=dos
call Say('edit! a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780D0A790D0A, 'a', 'b')
set readonly
call Say('edit! a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780D0A790D0A, 'a', 'b')
call setfperm('a', 'r--------')
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780D0A790D0A, 'a', 'b')
silent edit a
call Say('edit')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780D0A790D0A, 'a', 'b')
silent edit a
call Say('edit!')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A790A, 'a', 'b')
silent edit a
call writefile(['p', 'q', 'r'], 'a')
call Say('edit!')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A, 'a', 'b')
call writefile(0z790D0A, 'b', 'b')
call Say('edit a')
call Say('edit b')
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A, 'a', 'b')
call writefile(0z790D0A, 'b', 'b')
call Say('args a b')
call Say('next')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A, 'a', 'b')
call writefile(0z790D0A, 'b', 'b')
call Say('split b')
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A, 'a', 'b')
call Say('read a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780D0A790D0A, 'a', 'b')
call Say('read a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780D0A790D0A, 'a', 'b')
call Say('0read a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A, 'a', 'b')
call Say('read nofile')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780D0A790D0A, 'a', 'b')
call Say('sp a')
call Say('sp a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780D0A790D0A, 'a', 'b')
call Say('badd a')
call Say('buffer a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780D0A790D0A, 'a', 'b')
call Say('sbuffer a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A, 'a', 'b')
set shortmess+=F
call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A, 'a', 'b')
silent call Say('edit a')
"---
set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
call writefile(0z780A, 'a', 'b')
set nomore
call Say('edit a')
