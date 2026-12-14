set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
smap a <BS>
normal! gg
execute "normal! jl"
execute "normal! l"
execute "normal! jl"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>iw" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>iw" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=stopsel
set selectmode=
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
execute "normal! jl"
execute "normal! $"
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! 日" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>%" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set keymodel=stopsel
set selectmode=
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! e"
execute "normal! l"
call feedkeys("\<C-S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
smap a <BS>
normal! gg
execute "normal! 2w"
execute "normal! w"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
call feedkeys("V", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! w"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Down>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! g\<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=startsel,stopsel
set selectmode=
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! w"
execute "normal! e"
execute "normal! jl"
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
smap z X
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! w"
execute "normal! jl"
execute "normal! jl"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel
set selectmode=key,cmd
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! l"
execute "normal! $"
execute "normal! jl"
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! $"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Del>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! j"
execute "normal! $"
execute "normal! w"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! jl"
execute "normal! $"
execute "normal! l"
call feedkeys("\<C-v>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! j"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Home>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
smap z X
normal! gg
execute "normal! 2w"
execute "normal! j"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! e"
execute "normal! w"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>ip" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! j"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<S-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
set keymodel=stopsel
set selectmode=key,cmd
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
vmap z <Esc>
normal! gg
call feedkeys("\<S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-o>w", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
snoremap z <Right>
normal! gg
execute "normal! l"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Down>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Down>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
execute "normal! l"
call feedkeys("\<C-S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
vnoremap a <Del>
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
execute "normal! l"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
vmap z <Esc>
normal! gg
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>w" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>w" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
smap x <Cmd>let g:m = mode()<CR>
normal! gg
execute "normal! l"
execute "normal! w"
execute "normal! jl"
call feedkeys("\<C-v>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! 2w"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=startsel
set selectmode=
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Esc>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! jl"
execute "normal! e"
call feedkeys("v", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! 日" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! $"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! w"
execute "normal! w"
call feedkeys("vjl", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! 2w"
call feedkeys("vl", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! e"
execute "normal! $"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>w" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>\<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! jl"
execute "normal! jl"
execute "normal! l"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! w"
execute "normal! j"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>G" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>ip" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<S-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! 日" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>%" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>ip" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! l"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
execute "normal! w"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Down>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! $"
execute "normal! $"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! g\<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! 日" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! w"
execute "normal! 2w"
execute "normal! e"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>G" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>U" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! l"
execute "normal! j"
execute "normal! w"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>c" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! j"
execute "normal! w"
execute "normal! e"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>c" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! g\<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! 2w"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>c" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! j"
execute "normal! 2w"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! 日" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! $"
execute "normal! $"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Down>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>J" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
set keymodel=startsel
set selectmode=
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
call feedkeys("v", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! 日" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! jl"
execute "normal! l"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>c" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
xmap z y
normal! gg
execute "normal! jl"
execute "normal! jl"
execute "normal! $"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>ip" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>\<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! jl"
execute "normal! e"
execute "normal! jl"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>%" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set keymodel=startsel,stopsel
set selectmode=key,cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! e"
execute "normal! j"
execute "normal! $"
call feedkeys("\<S-Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Left>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! j"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! $"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! $"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>G" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>r!" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! j"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel
set selectmode=key
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! 2w"
execute "normal! l"
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Esc>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("x", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
set keymodel=startsel
set selectmode=
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! j"
execute "normal! w"
call feedkeys("\<C-S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Del>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! j"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel
set selectmode=key,cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>p" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! e"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>\<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! j"
execute "normal! j"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! j"
execute "normal! $"
execute "normal! 2w"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Down>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<S-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! jl"
execute "normal! jl"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>r!" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! 2w"
execute "normal! jl"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! l"
execute "normal! jl"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>ip" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! j"
execute "normal! w"
execute "normal! j"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>G" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! e"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! e"
execute "normal! l"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! j"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
smap <C-j> <Right>
normal! gg
execute "normal! w"
execute "normal! $"
execute "normal! jl"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=stopsel
set selectmode=key
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! w"
call feedkeys("\<C-S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-o>w", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
vnoremap a <Del>
normal! gg
execute "normal! jl"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal!  " | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! e"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! jl"
call feedkeys("\<S-Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-o>w", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! 2w"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
smap z X
normal! gg
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! jl"
execute "normal! j"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! w"
execute "normal! 2w"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>G" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>G" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! 日" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! w"
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! 2w"
execute "normal! e"
execute "normal! j"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>ip" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! $"
execute "normal! $"
execute "normal! e"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>ip" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>r!" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! $"
execute "normal! e"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! $"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! g\<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
execute "normal! jl"
execute "normal! j"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! 2w"
execute "normal! e"
execute "normal! 2w"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! w"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Left>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>iw" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! w"
execute "normal! 2w"
execute "normal! jl"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel
set selectmode=key,cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! jl"
execute "normal! e"
call feedkeys("\<S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal!  " | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! $"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! w"
execute "normal! w"
execute "normal! jl"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>\<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! g\<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=stopsel
set selectmode=
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! jl"
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("x", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! $"
execute "normal! jl"
call feedkeys("\<C-v>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>\<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
set keymodel=startsel
set selectmode=
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
smap <C-j> <Right>
normal! gg
execute "normal! l"
call feedkeys("\<Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("x", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=stopsel
set selectmode=
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
call feedkeys("\<S-Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Left>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>ip" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
smap <C-j> <Right>
normal! gg
execute "normal! jl"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>r!" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! 2w"
execute "normal! w"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<S-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! jl"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! 2w"
execute "normal! w"
execute "normal! j"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! jl"
execute "normal! j"
execute "normal! l"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key,cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
vnoremap a <Del>
normal! gg
execute "normal! w"
execute "normal! 2w"
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! $"
execute "normal! j"
execute "normal! $"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=startsel,stopsel
set selectmode=key
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! l"
execute "normal! $"
execute "normal! j"
call feedkeys("\<S-PageDown>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
execute "normal! l"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
set keymodel=startsel
set selectmode=key
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! j"
execute "normal! j"
execute "normal! 2w"
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
vmap z <Esc>
normal! gg
execute "normal! l"
execute "normal! 2w"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
smap a <BS>
normal! gg
execute "normal! j"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>\<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! j"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>J" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
smap x <Cmd>let g:m = mode()<CR>
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! l"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>\<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>w" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>c" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! $"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Home>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>G" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! g\<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>c" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! w"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>r!" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! $"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>G" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Down>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! j"
execute "normal! e"
execute "normal! j"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Left>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=stopsel
set selectmode=key,cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! $"
call feedkeys("\<Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! e"
execute "normal! 2w"
execute "normal! jl"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel
set selectmode=key
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! l"
call feedkeys("\<S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! jl"
execute "normal! e"
execute "normal! l"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>\<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! l"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! 日" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key,cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! w"
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Esc>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
call feedkeys("v", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! e"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! j"
execute "normal! e"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>G" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
call feedkeys("\<Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! jl"
execute "normal! jl"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
set keymodel=startsel
set selectmode=key
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! l"
execute "normal! j"
execute "normal! l"
call feedkeys("\<C-S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! e"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>%" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=stopsel
set selectmode=key
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
smap a <BS>
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! e"
execute "normal! j"
call feedkeys("\<S-Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
set keymodel=startsel,stopsel
set selectmode=
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! w"
execute "normal! jl"
execute "normal! jl"
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("x", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("x", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>r!" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
snoremap z <Right>
normal! gg
execute "normal! $"
execute "normal! e"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<S-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set keymodel=stopsel
set selectmode=key,cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
vnoremap a <Del>
normal! gg
execute "normal! w"
call feedkeys("\<Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
execute "normal! 2w"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
smap z X
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! w"
execute "normal! e"
execute "normal! $"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<S-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
set keymodel=startsel
set selectmode=key,cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! w"
call feedkeys("v", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! jl"
execute "normal! jl"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>c" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! l"
execute "normal! $"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! jl"
execute "normal! l"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
set keymodel=stopsel
set selectmode=key
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! jl"
call feedkeys("\<C-S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("x", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>U" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! 2w"
execute "normal! e"
execute "normal! 2w"
call feedkeys("V", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Left>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>%" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
set keymodel=stopsel
set selectmode=key
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>J" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=stopsel
set selectmode=key
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
smap a <BS>
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>p" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! 2w"
execute "normal! 2w"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! g\<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<S-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
set keymodel=stopsel
set selectmode=
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! j"
call feedkeys("\<S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-o>w", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-o>w", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>p" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! w"
execute "normal! l"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! l"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! 2w"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>w" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Left>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<S-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! $"
execute "normal! j"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! $"
execute "normal! jl"
execute "normal! e"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=stopsel
set selectmode=
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! j"
execute "normal! l"
call feedkeys("\<S-PageDown>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
snoremap z <Right>
normal! gg
execute "normal! w"
execute "normal! j"
execute "normal! 2w"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! jl"
execute "normal! e"
call feedkeys("vl", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>r!" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
set keymodel=startsel,stopsel
set selectmode=key
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! l"
execute "normal! e"
execute "normal! e"
call feedkeys("\<Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
smap <C-j> <Right>
normal! gg
execute "normal! jl"
execute "normal! e"
execute "normal! jl"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! $"
execute "normal! j"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>U" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! $"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
snoremap z <Right>
normal! gg
execute "normal! w"
execute "normal! j"
execute "normal! jl"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! j"
execute "normal! j"
execute "normal! l"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal!  " | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! w"
execute "normal! 2w"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Left>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Down>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! e"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! l"
execute "normal! $"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! l"
execute "normal! $"
execute "normal! jl"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>J" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! $"
execute "normal! e"
execute "normal! $"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
vmap z <Esc>
normal! gg
execute "normal! j"
execute "normal! w"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>J" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! j"
execute "normal! jl"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal!  " | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! j"
execute "normal! jl"
execute "normal! jl"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! 2w"
call feedkeys("\<C-v>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! j"
execute "normal! w"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Home>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
smap <C-j> <Right>
normal! gg
execute "normal! jl"
execute "normal! e"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>U" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! w"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>p" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>ip" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! w"
execute "normal! l"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
set keymodel=stopsel
set selectmode=key
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! w"
execute "normal! j"
call feedkeys("\<C-S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Del>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
set keymodel=stopsel
set selectmode=key
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! e"
execute "normal! $"
execute "normal! w"
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-o>w", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-o>w", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! 2w"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Left>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>%" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel
set selectmode=key,cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
set keymodel=stopsel
set selectmode=key,cmd
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal!  " | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! 2w"
execute "normal! 2w"
call feedkeys("\<S-PageDown>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-o>w", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("x", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>J" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! l"
execute "normal! l"
execute "normal! l"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Home>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! e"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! $"
execute "normal! 2w"
execute "normal! j"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! e"
execute "normal! l"
execute "normal! j"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key,cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! 2w"
execute "normal! e"
call feedkeys("v", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! 日" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
execute "normal! l"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! l"
execute "normal! $"
execute "normal! l"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! w"
execute "normal! 2w"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Left>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>%" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=stopsel
set selectmode=key
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
snoremap z <Right>
normal! gg
execute "normal! w"
execute "normal! w"
execute "normal! 2w"
call feedkeys("\<C-S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! $"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>U" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
snoremap z <Right>
normal! gg
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! 2w"
execute "normal! $"
execute "normal! 2w"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal!  " | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=stopsel
set selectmode=key,cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! e"
call feedkeys("\<C-S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>U" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! $"
execute "normal! e"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! jl"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
smap <C-j> <Right>
normal! gg
execute "normal! 2w"
execute "normal! 2w"
execute "normal! l"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! j"
execute "normal! j"
execute "normal! $"
call feedkeys("vl", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>w" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! e"
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=stopsel
set selectmode=
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! e"
execute "normal! jl"
call feedkeys("v", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>c" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! $"
execute "normal! j"
execute "normal! 2w"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
execute "normal! j"
execute "normal! w"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Home>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>J" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! jl"
execute "normal! $"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! l"
execute "normal! j"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>p" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
smap z X
normal! gg
execute "normal! jl"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>p" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! 2w"
execute "normal! w"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
smap <C-j> <Right>
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Left>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! w"
execute "normal! l"
execute "normal! 2w"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>c" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! j"
execute "normal! jl"
execute "normal! l"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>%" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
set keymodel=startsel,stopsel
set selectmode=key
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! jl"
execute "normal! w"
execute "normal! l"
call feedkeys("\<S-End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! w"
execute "normal! 2w"
execute "normal! $"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Del>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Home>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! 2w"
execute "normal! w"
execute "normal! $"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! w"
execute "normal! l"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! j"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Down>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>G" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! g\<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
snoremap z <Right>
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! w"
execute "normal! l"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! j"
execute "normal! $"
execute "normal! 2w"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Down>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! l"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Down>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! e"
execute "normal! jl"
execute "normal! l"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>U" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key,cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
smap a <BS>
normal! gg
call feedkeys("\<C-S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
vnoremap a <Del>
normal! gg
execute "normal! w"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>iw" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Down>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=stopsel
set selectmode=key
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! w"
execute "normal! e"
call feedkeys("\<S-PageDown>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
vmap z <Esc>
normal! gg
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! g\<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>p" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! $"
execute "normal! 2w"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=stopsel
set selectmode=
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! e"
execute "normal! e"
call feedkeys("\<S-End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>r!" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! jl"
execute "normal! e"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>r!" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=stopsel
set selectmode=key
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
smap a <BS>
normal! gg
execute "normal! w"
call feedkeys("\<S-End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! w"
execute "normal! 2w"
execute "normal! l"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>G" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Left>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Del>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
set keymodel=startsel,stopsel
set selectmode=key
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! w"
execute "normal! e"
call feedkeys("\<S-Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
smap <C-j> <Right>
normal! gg
execute "normal! w"
call feedkeys("\<C-v>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! 日" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! e"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=startsel,stopsel
set selectmode=key,cmd
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! l"
execute "normal! l"
execute "normal! w"
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key,cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! 2w"
execute "normal! e"
execute "normal! j"
call feedkeys("\<S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! jl"
execute "normal! jl"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! g\<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<S-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=startsel
set selectmode=
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
call feedkeys("\<S-Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-o>w", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=stopsel
set selectmode=key
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
xmap z y
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! $"
execute "normal! j"
call feedkeys("\<S-PageDown>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("x", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
smap x <Cmd>let g:m = mode()<CR>
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! 2w"
execute "normal! j"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key,cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
call feedkeys("\<S-Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Del>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key,cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Esc>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("x", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("x", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>J" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=startsel,stopsel
set selectmode=key,cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
execute "normal! e"
call feedkeys("\<S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-o>w", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
smap z X
normal! gg
execute "normal! w"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! 2w"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
vnoremap a <Del>
normal! gg
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Left>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=stopsel
set selectmode=key
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! jl"
call feedkeys("\<S-Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Esc>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! $"
execute "normal! j"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! j"
execute "normal! 2w"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>J" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! w"
execute "normal! 2w"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>%" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
set keymodel=stopsel
set selectmode=key,cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! $"
execute "normal! $"
call feedkeys("\<S-PageDown>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>U" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=stopsel
set selectmode=
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
smap <C-j> <Right>
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
call feedkeys("\<C-S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
set keymodel=startsel,stopsel
set selectmode=key
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! jl"
execute "normal! j"
call feedkeys("\<S-Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-o>w", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! w"
execute "normal! jl"
execute "normal! 2w"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
snoremap z <Right>
normal! gg
execute "normal! $"
execute "normal! jl"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<S-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>iw" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set keymodel=startsel,stopsel
set selectmode=
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! w"
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! $"
execute "normal! $"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>p" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! w"
execute "normal! j"
execute "normal! jl"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! 2w"
execute "normal! e"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Down>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! 2w"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! $"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>\<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! e"
execute "normal! e"
call feedkeys("vjl", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>%" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>w" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>U" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! $"
execute "normal! 2w"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
vnoremap a <Del>
normal! gg
execute "normal! jl"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<S-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Del>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! l"
execute "normal! w"
execute "normal! w"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>U" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=startsel,stopsel
set selectmode=
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
call feedkeys("\<S-PageDown>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Esc>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>p" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! w"
execute "normal! jl"
execute "normal! l"
call feedkeys("\<S-End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! j"
execute "normal! w"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>ip" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! j"
execute "normal! j"
execute "normal! jl"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>G" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>J" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! jl"
execute "normal! jl"
call feedkeys("vjl", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
vmap z <Esc>
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! 2w"
execute "normal! $"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! $"
execute "normal! e"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>\<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
set keymodel=startsel,stopsel
set selectmode=key
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! 2w"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Home>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>c" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! e"
execute "normal! e"
execute "normal! j"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>p" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
xmap z y
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! w"
execute "normal! 2w"
execute "normal! jl"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>ip" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>%" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! $"
execute "normal! l"
execute "normal! e"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! 2w"
execute "normal! jl"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>w" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>%" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>c" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! jl"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>G" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key,cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! e"
execute "normal! jl"
execute "normal! w"
call feedkeys("\<S-End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal!  " | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! 2w"
execute "normal! w"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! l"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! w"
execute "normal! l"
call feedkeys("v", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>U" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! 2w"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Home>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! w"
execute "normal! 2w"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>ip" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>r!" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=startsel
set selectmode=
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
vnoremap a <Del>
normal! gg
execute "normal! $"
execute "normal! e"
execute "normal! e"
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal!  " | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=startsel,stopsel
set selectmode=key,cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! e"
execute "normal! j"
call feedkeys("\<S-Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! w"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Down>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! 2w"
execute "normal! w"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>U" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! j"
execute "normal! 2w"
execute "normal! e"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>\<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal!  " | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set keymodel=stopsel
set selectmode=key,cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>r!" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! $"
execute "normal! j"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
smap z X
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! j"
execute "normal! $"
execute "normal! j"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<S-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! 日" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! w"
execute "normal! l"
execute "normal! $"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Left>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
vmap z <Esc>
normal! gg
execute "normal! jl"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
execute "normal! w"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>r!" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=stopsel
set selectmode=key
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! w"
execute "normal! l"
call feedkeys("\<S-Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("x", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-o>w", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! e"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! $"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Del>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! 2w"
execute "normal! j"
execute "normal! j"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>J" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! j"
execute "normal! jl"
execute "normal! w"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! 2w"
execute "normal! e"
execute "normal! jl"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<S-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
smap x <Cmd>let g:m = mode()<CR>
normal! gg
execute "normal! jl"
execute "normal! j"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=stopsel
set selectmode=
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
xmap z y
normal! gg
execute "normal! jl"
call feedkeys("\<S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! l"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Home>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>ip" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>c" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! j"
execute "normal! jl"
execute "normal! j"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! 日" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! jl"
execute "normal! jl"
execute "normal! l"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! 2w"
execute "normal! jl"
execute "normal! j"
call feedkeys("\<C-v>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>%" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! w"
execute "normal! j"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>U" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
set keymodel=startsel,stopsel
set selectmode=
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
call feedkeys("v", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! j"
execute "normal! l"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>\<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! l"
call feedkeys("\<C-v>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! jl"
execute "normal! l"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Left>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key,cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
call feedkeys("\<Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
smap <C-j> <Right>
normal! gg
execute "normal! l"
execute "normal! jl"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=stopsel
set selectmode=key,cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
call feedkeys("\<C-S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>J" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
smap a <BS>
normal! gg
execute "normal! l"
execute "normal! jl"
execute "normal! e"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>iw" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>o" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! 日" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! 2w"
execute "normal! w"
execute "normal! $"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal!  " | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! $"
execute "normal! 2w"
execute "normal! jl"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Left>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set keymodel=startsel,stopsel
set selectmode=key,cmd
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! j"
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set keymodel=startsel,stopsel
set selectmode=key
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! e"
execute "normal! 2w"
execute "normal! jl"
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>J" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! w"
execute "normal! jl"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal!  " | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
vmap z <Esc>
normal! gg
execute "normal! e"
execute "normal! jl"
execute "normal! 2w"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>%" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>U" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! w"
execute "normal! 2w"
execute "normal! jl"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! jl"
execute "normal! jl"
call feedkeys("\<S-Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-o>w", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
smap <C-j> <Right>
normal! gg
execute "normal! e"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! é" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! j"
execute "normal! w"
execute "normal! $"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Del>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=stopsel
set selectmode=
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! $"
execute "normal! 2w"
call feedkeys("\<S-PageDown>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! $"
execute "normal! $"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>\<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>iw" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<S-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
smap <C-j> <Right>
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! j"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>c" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
snoremap z <Right>
normal! gg
execute "normal! e"
execute "normal! $"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>U" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=startsel,stopsel
set selectmode=
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! 2w"
execute "normal! w"
execute "normal! $"
call feedkeys("\<S-Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>%" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! $"
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! g\<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>r!" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set keymodel=stopsel
set selectmode=key,cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
smap a <BS>
normal! gg
execute "normal! w"
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
smap a <BS>
normal! gg
execute "normal! $"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! 2w"
execute "normal! j"
execute "normal! e"
execute "normal! gh\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>\<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key,cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! $"
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
execute "normal! vl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel
set selectmode=key
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<End>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
vnoremap a <Del>
normal! gg
execute "normal! e"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! e"
execute "normal! l"
execute "normal! e"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
execute "normal! e"
execute "normal! jl"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>ip" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
smap <C-j> <Right>
normal! gg
execute "normal! 2w"
execute "normal! jl"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>gg" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>r!" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! $"
execute "normal! j"
execute "normal! $"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>$" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Up>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=stopsel
set selectmode=
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! w"
call feedkeys("\<Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! 2w"
call feedkeys("v", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>0" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
smap a <BS>
normal! gg
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Down>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=stopsel
set selectmode=
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! 2w"
execute "normal! 2w"
execute "normal! l"
call feedkeys("\<S-PageDown>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! 日" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
set keymodel=startsel
set selectmode=key,cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
call feedkeys("\<C-S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Esc>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! 日" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>\<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! w"
execute "normal! w"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Del>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! 2w"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>c" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set keymodel=startsel,stopsel
set selectmode=key
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! j"
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel
set selectmode=key,cmd
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
set keymodel=startsel
set selectmode=key,cmd
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! j"
execute "normal! l"
call feedkeys("\<Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Del>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! 2w"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>e" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>J" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! j"
execute "normal! w"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! l"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! $"
execute "normal! 2w"
execute "normal! 2w"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>w" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal!  " | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
set keymodel=stopsel
set selectmode=
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! $"
execute "normal! w"
call feedkeys("\<Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-o>w", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! j"
execute "normal! jl"
execute "normal! jl"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=key,cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! jl"
execute "normal! l"
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>y" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>%" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>w" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal!  " | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
vmap z <Esc>
normal! gg
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>p" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! 2w"
execute "normal! w"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<S-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>w" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set selectmode=cmd
set keymodel=startsel
set selectmode=
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
normal! gg
execute "normal! j"
call feedkeys("\<S-Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>\<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set selectmode=cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! $"
execute "normal! g\<C-h>\<Down>\<Right>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! 2w"
execute "normal! \<C-v>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>b" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>~" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
smap z X
normal! gg
execute "normal! j"
execute "normal! e"
execute "normal! w"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>w" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Down>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! g\<C-h>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=startsel,stopsel
set selectmode=
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Up>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! l"
execute "normal! 2w"
execute "normal! l"
execute "normal! gH"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=exclusive
set selectmode=cmd
set keymodel=startsel
set selectmode=key,cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! w"
execute "normal! l"
call feedkeys("\<C-S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! e"
execute "normal! $"
execute "normal! gh"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-g>\<C-g>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>U" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
set keymodel=stopsel
set selectmode=key,cmd
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
smap z X
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
call feedkeys("\<S-Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("x", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! j"
execute "normal! v"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>2l" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<CR>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
set keymodel=stopsel
set selectmode=key
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
smap a <BS>
normal! gg
call feedkeys("\<C-S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<S-Down>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<C-S-Right>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
call feedkeys("\<Home>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<BS>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=exclusive
call setline(1, ['alpha beta gamma', 'second line here', 'third'])
normal! gg
execute "normal! j"
execute "normal! 2w"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<M-x>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<End>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Left>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=old
set keymodel=stopsel
set selectmode=
call setline(1, ['one two three four', 'x', '', '日本語 text ünï', 'tail end'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
call feedkeys("\<C-S-Left>", 'xt')
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! d" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
let g:mc = []
autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)
normal! gg
execute "normal! e"
execute "normal! w"
execute "normal! $"
execute "normal! vjl"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>j" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! ab" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
echo string(g:mc)
"---
set report=1000 nostartofline
set selection=old
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! $"
execute "normal! 2w"
execute "normal! jl"
execute "normal! gH\<Down>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>G" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<Esc>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['a b c d e f g h i j', 'klm nop qrs', 'tuv wxy z'])
normal! gg
execute "normal! j"
execute "normal! e"
execute "normal! V"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gh" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>J" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
"---
set report=1000 nostartofline
set selection=inclusive
call setline(1, ['foo(bar, baz)', '  indented	tab line', 'last'])
normal! gg
execute "normal! g\<C-h>"
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! gH" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<S-Right>" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
if mode() !=# 'n' | execute "normal! \<C-o>x" | endif
echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('"')) getregtype('"')
echo exists('g:m') ? g:m : ''
