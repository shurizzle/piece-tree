mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("ab")
try | echo [getchar(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("ab")
try | echo [getcharstr(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("ab")
try | echo [getchar(1), getchar(1), getchar(), getchar(0), getchar(0), getchar(0), getchar(1)] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("a")
try | echo [getchar(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("a")
try | echo [getcharstr(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("a")
try | echo [getchar(1), getchar(1), getchar(), getchar(0), getchar(0), getchar(0), getchar(1)] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<F5>")
try | echo [getchar(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<F5>")
try | echo [getcharstr(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<F5>")
try | echo [getchar(1), getchar(1), getchar(), getchar(0), getchar(0), getchar(0), getchar(1)] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<M-x>\<C-A>")
try | echo [getchar(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<M-x>\<C-A>")
try | echo [getcharstr(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<M-x>\<C-A>")
try | echo [getchar(1), getchar(1), getchar(), getchar(0), getchar(0), getchar(0), getchar(1)] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<CR>\<Esc>\<BS>\<Tab>")
try | echo [getchar(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<CR>\<Esc>\<BS>\<Tab>")
try | echo [getcharstr(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<CR>\<Esc>\<BS>\<Tab>")
try | echo [getchar(1), getchar(1), getchar(), getchar(0), getchar(0), getchar(0), getchar(1)] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("é😀")
try | echo [getchar(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("é😀")
try | echo [getcharstr(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("é😀")
try | echo [getchar(1), getchar(1), getchar(), getchar(0), getchar(0), getchar(0), getchar(1)] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<Left>\<S-Right>\<C-Home>")
try | echo [getchar(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<Left>\<S-Right>\<C-Home>")
try | echo [getcharstr(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<Left>\<S-Right>\<C-Home>")
try | echo [getchar(1), getchar(1), getchar(), getchar(0), getchar(0), getchar(0), getchar(1)] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<S-F5>\<C-Left>\<Del>")
try | echo [getchar(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<S-F5>\<C-Left>\<Del>")
try | echo [getcharstr(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<S-F5>\<C-Left>\<Del>")
try | echo [getchar(1), getchar(1), getchar(), getchar(0), getchar(0), getchar(0), getchar(1)] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<Plug>a\<Ignore>b")
try | echo [getchar(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<Plug>a\<Ignore>b")
try | echo [getcharstr(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<Plug>a\<Ignore>b")
try | echo [getchar(1), getchar(1), getchar(), getchar(0), getchar(0), getchar(0), getchar(1)] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<S-Tab>\<kEnter>\<Space>")
try | echo [getchar(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<S-Tab>\<kEnter>\<Space>")
try | echo [getcharstr(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<S-Tab>\<kEnter>\<Space>")
try | echo [getchar(1), getchar(1), getchar(), getchar(0), getchar(0), getchar(0), getchar(1)] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<C-Space>\<M-Space>")
try | echo [getchar(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<C-Space>\<M-Space>")
try | echo [getcharstr(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<C-Space>\<M-Space>")
try | echo [getchar(1), getchar(1), getchar(), getchar(0), getchar(0), getchar(0), getchar(1)] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<A-b>\<M-C-x>")
try | echo [getchar(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getchar(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<A-b>\<M-C-x>")
try | echo [getcharstr(), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
try | echo [getcharstr(0), getcharmod()] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("\<A-b>\<M-C-x>")
try | echo [getchar(1), getchar(1), getchar(), getchar(0), getchar(0), getchar(0), getchar(1)] | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
echo getchar(0) getchar(1) getcharmod() getcharstr(0) getcharstr(1)
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getchar(-1) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getcharstr(-1) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getchar(2) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getcharstr(2) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getchar("a") | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getcharstr("a") | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getchar([]) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getcharstr([]) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getchar({}) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getcharstr({}) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getchar(5) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getcharstr(5) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getchar(1.5) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getcharstr(1.5) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getchar(v:true) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getcharstr(v:true) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getchar(v:false) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getcharstr(v:false) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getchar(v:null) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("x")
try | echo getcharstr(v:null) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getchar(0, {"number": 1}) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getcharstr(0, {"number": 1}) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getchar(1, {}) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getcharstr(1, {}) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getchar(1, 5) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getcharstr(1, 5) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getchar(0, {"cursor": "keep"}) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getcharstr(0, {"cursor": "keep"}) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getchar(0, {"simplify": v:false}) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getcharstr(0, {"simplify": v:false}) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getchar({"cursor": "keep"}) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getcharstr({"cursor": "keep"}) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getchar({"number": v:true}) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getcharstr({"number": v:true}) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getchar({"simplify": 0}) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getcharstr({"simplify": 0}) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getchar({"cursor": "bad"}) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getcharstr({"cursor": "bad"}) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getchar({"x": 1}) | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xy")
try | echo getcharstr({"x": 1}) | catch | echo v:exception | endtry
try | echo getcharstr(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("abc")
try | echo map(range(5), "getchar(0)") | catch | echo v:exception | endtry
try | echo getchar(0) | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xyz")
call feedkeys("123", "i")
try | echo map(range(6), "getchar(0)") | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys("xyz")
call feedkeys("123", "t")
try | echo map(range(6), "getchar(0)") | catch | echo v:exception | endtry
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
execute "normal :let g:c = getchar()\<CR>x"
echo g:c
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
execute "normal :let g:c = getchar()\<CR>"
echo g:c
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
execute "normal :let g:c = getchar(0)\<CR>"
echo g:c
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
execute "normal :let g:c = getchar(1)\<CR>"
echo g:c
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
execute "normal :let g:c = getcharstr()\<CR>"
echo string(g:c)
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
execute "normal :let g:c = [getchar(), getchar()]\<CR>ab"
echo g:c
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
execute "normal :let g:c = [getchar(), getchar()]\<CR>a"
echo g:c
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
nnoremap Q :let g:c = getchar()<CR>
execute "normal Qx"
echo g:c
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
nnoremap <expr> Q getcharstr()
execute "normal Qx"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
nnoremap <expr> Q "i" . getcharstr() . "\<Esc>"
execute "normal Qx"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
nnoremap <expr> Q getcharstr()
execute "normal Q"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
nnoremap <expr> Q getchar()
execute "normal Qx"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
cnoremap <expr> Q getcharstr()
execute "normal :echo \"Qy\<CR>"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
inoremap <expr> Q getcharstr()
execute "normal iQz\<Esc>"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
xnoremap <expr> Q mode() ==# "V" ? ":normal! @" . getcharstr() . "\<CR>" : "Q"
let @q = "A!\<Esc>"
execute "normal VjQq"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
let @q = "A!\<Esc>"
xnoremap @ :<C-u>execute ":'<,'>normal @" . nr2char(getchar())<CR>
execute "normal Vj@q"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
cnoremap <expr> X Cap()
let g:q = "none"
call feedkeys(":abX\<Esc>", "xt")
echo g:q
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
cnoremap <expr> X Cap()
let g:q = "none"
call feedkeys(":ab\<Left>X\<Esc>", "xt")
echo g:q
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
cnoremap <expr> X Cap()
let g:q = "none"
call feedkeys(":\<Left>X\<Esc>", "xt")
echo g:q
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
cnoremap <expr> X Cap()
let g:q = "none"
call feedkeys("/foX\<Esc>", "xt")
echo g:q
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
cnoremap <expr> X Cap()
let g:q = "none"
call feedkeys("?foX\<Esc>", "xt")
echo g:q
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
cnoremap <expr> X Cap()
let g:q = "none"
call feedkeys(":éX\<Esc>", "xt")
echo g:q
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
cnoremap <expr> X Cap()
let g:q = "none"
call feedkeys(":éa\<Left>X\<Esc>", "xt")
echo g:q
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
cnoremap <expr> X Cap()
let g:q = "none"
call feedkeys(":a😀X\<Esc>", "xt")
echo g:q
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
cnoremap <expr> X Cap()
let g:q = "none"
call feedkeys("/éX\<Esc>", "xt")
echo g:q
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
cnoremap <expr> X Cap()
let g:q = "none"
call feedkeys(":X\<Esc>", "xt")
echo g:q
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
cnoremap <expr> X Cap()
let g:q = "none"
call feedkeys(":echo X\<Esc>", "xt")
echo g:q
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
echo [getcmdline(), getcmdpos(), getcmdtype()]
call feedkeys(":echo string([getcmdline(), getcmdpos(), getcmdtype()])\<CR>", "xt")
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
call feedkeys(":let g:q = string([getcmdline(), getcmdpos(), getcmdtype()])\<CR>", "xt")
echo g:q
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
cnoremap <expr> X Cap()
call feedkeys(":abX\<CR>", "xt")
echo g:q
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
cnoremap <expr> X Cap()
let g:q = "none"
call feedkeys(":abX\<C-C>", "xt")
echo g:q getcmdline()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
echo string(reg_recorded())
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
function! Cap()
  let g:q = [getcmdline(), getcmdpos(), getcmdtype()]
  return ''
endfunction
call setline(1, ['abc def', 'second'])
normal gg0
echo reg_recorded(1)