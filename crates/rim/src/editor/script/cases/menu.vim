function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo execute('menu')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo execute('menu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo S(menu_info('PopUp.Paste', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo S(menu_info('PopUp.Paste', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo S(menu_info('PopUp.Paste', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo S(menu_info('PopUp.Select All', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo S(menu_info('PopUp.Select All', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo S(menu_info('PopUp.Select All', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo S(menu_info('PopUp'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo S(menu_info(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo S(menu_get('PopUp'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo S(menu_get('PopUpn'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo S(menu_get('PopUpv', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo S(menu_info('PopUp.Cut', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo S(menu_info('PopUp.Cut', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo S(menu_info('PopUp.-1-', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo execute('nmenu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo execute('vmenu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo execute('imenu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo execute('amenu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
echo execute('menu PopUp.Paste')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
aunmenu PopUp
echo execute('menu')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
aunmenu PopUp.Paste
echo execute('menu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
aunmenu *
echo execute('menu')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu *
echo execute('menu')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nunmenu PopUp.Paste
echo execute('menu PopUp')
echo S(menu_info('PopUp.Paste', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu disable PopUp.Paste
echo execute('menu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu disable PopUp
echo execute('menu PopUp')
amenu enable PopUp
echo execute('menu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu PopUp.Select\ All
echo mode() getpos('.')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu PopUp
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu PopUp.Nope
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu v PopUp.Select\ All
echo mode()
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu enable Foo.Bar
7nmenu <special> Foo.Baz :let g:y = 2<CR>
noremenu! 3.4.5.6.7.8.9.1.2.3.4 Top.A\ B :let g:x = 1<CR>
echo S(menu_info('Top.x', 's'))
execute "normal! j"
1,2emenu i Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('menu! Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7cnoremenu Foo.Ba&r :let g:y = 2<CR>
imenu <silent> <script> 1000 Top.T<Tab>abc text <lt>x>
inoremenu 10 Top.A\ B <Cmd>let g:z = 3<CR>
7tmenu <script> 5.5.5 Foo.Baz tip two
vnoremenu icon=foo.png Top.&&Amp "agP
xnoremenu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 PopUp.Foo text <lt>x>
echo S(menu_info('Top.A B', 's'))
echo S(menu_get('PopUp'))
execute "normal! \<C-V>jl"
emenu s Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu 3.4.5.6.7.8.9.1.2.3.4 Z.a ix<Esc>
tmenu <special> 1000 Z.a a tip
inoremenu 10.20 Top.&&Amp text <lt>x>
ounmenu Top.&&Amp
amenu enable Top.A\ B
300cmenu Top.A\.B :let g:y = 2<CR>
echo S(menu_info('', 'n'))
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu Foo
0xnoremenu <special> Foo.Bar.Qux text <lt>x>
nnoremenu <silent> Top.T<Tab>abc :let g:y = 2<CR>
7amenu ]Hidden.x :let g:x = 1<CR>
7noremenu <special> Top.&File.&Open<Tab>^O :let g:x = 1<CR>
7noremenu icon=foo.png Top.T<Tab>abc "agP
execute "normal! j"
1,2emenu i Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Nope'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7tlnoremenu Top.A\.B :let g:x = 1<CR>
omenu <silent> <script> 20.Top.A\ B :let g:y = 2<CR>
0imenu <silent> 1000 Top.-sep- :let g:y = 2<CR>
300noremenu icon=foo.png Top.A\.B :let g:x = 1<CR>
onoremenu <silent> <script> 5.5.5 Foo.Baz <C-W>w
2emenu s Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nunmenu Foo
unmenu! Foo.-1-
imenu disable Top.&File.&Save
nnoremenu Top.&File.&Save gg
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
onoremenu Foo "agP
snoremenu <special> Top.-sep- text <lt>x>
xunmenu Top.A\.B
0cmenu <special> Top.&File.&Open<Tab>^O ihello<Esc>
noremenu <special> 20.Z.b.c ihello<Esc>
7smenu Foo text <lt>x>
echo S(menu_info('Foo.Bar', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300amenu 20.]Hidden.x text <lt>x>
2emenu s Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7onoremenu <script> Top.T<Tab>abc ihello<Esc>
echo S(menu_info('Nope', 'tl'))
echo S(menu_get('Top'))
echo S(menu_get('Top.&File', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu <silent> Top.&&Amp "agP
xnoremenu <silent> <script> Top.&File.&Open<Tab>^O <Nop>
echo S(menu_get('Foo.Bar', '!'))
execute "normal! \<C-V>jl"
1,3emenu n Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu 5.5.5 PopUp.Bar.Baz "agP
noremenu! <special> PopUp.Foo <C-W>w
7tmenu <silent> Foo.Bar.Qux a tip
tlmenu 10.20 Top.&&Amp ix<Esc>
menu! Top.A\.B
echo S(menu_info('Nope', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0nmenu <script> 1000 Foo ix<Esc>
tlmenu 10 Top.A\.B ihello<Esc>
vmenu disable PopUp.Foo
echo S(menu_info('Foo.Bar.Qux', 'n'))
echo execute('vmenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300tmenu <script> 20.Top.T<Tab>abc tip two
omenu <script> Foo.Bar "agP
echo S(menu_info('', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu icon=foo.png 1000 ]Hidden.x <Nop>
nmenu enable Z.b.c
echo S(menu_get('Top.A B', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu Top.A\.B ix<Esc>
nmenu <script> 20.Top.A\ B gg
execute "normal! $"
emenu s Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('xmenu Top.A B')
echo execute('imenu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu <silent> 20.Top.A\ B <Cmd>let g:z = 3<CR>
echo S(menu_get('', ''))
execute "normal! wvl"
emenu i Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 *
menu 20 Z.a
execute "normal! j"
1,3emenu o PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Nope', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! enable Nope
echo S(menu_get('', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7inoremenu <silent> Z.a :let g:x = 1<CR>
echo S(menu_get('', '!'))
echo S(menu_get('Nope', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu disable .x
echo S(menu_get('Top', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu 10.20 Top.-sep- <C-W>w
smenu 10.20 Foo <Cmd>let g:z = 3<CR>
anoremenu icon=foo.png 10 Top.x.y <Nop>
cunmenu Top.T<Tab>abc
echo S(menu_get('Nope'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu <script> 0 Foo.-1- text <lt>x>
imenu Z.b.c ihello<Esc>
noremenu <script> 20.Foo.Bar.Qux ihello<Esc>
iunmenu Z.a
echo S(menu_get('Foo.Bar', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu <silent> <script> 1000 Foo.Bar.Qux "agP
ounmenu Foo.Bar.Nope
unmenu! Top.-sep-
tmenu <special> Foo.-1- tip two
echo S(menu_get('Foo', 'c'))
execute "normal! $"
emenu n Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! \<C-V>jl"
emenu o Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu 0 Top.x.y gg
noremenu! <special> 0 PopUp.Foo ix<Esc>
300tlmenu <script> 1000 Z.a <Cmd>let g:z = 3<CR>
nnoremenu Top.-sep- ix<Esc>
7anoremenu icon=foo.png 0 Top.&&Amp :let g:y = 2<CR>
execute "normal! wvl"
emenu Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cnoremenu <special> 1000 Top.&&Amp :let g:x = 1<CR>
ounmenu Top.A\.B
nmenu enable Foo.Ba&r
echo S(menu_get('Nope', 'o'))
echo S(menu_get('Top'))
echo S(menu_info('Z', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu v Foo
0tlnoremenu Foo.-1- <C-W>w
emenu t Z.b.c
execute "normal! gg$v"
%emenu Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
2emenu v Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu c Foo
300vnoremenu <silent> Foo.-1- <Nop>
onoremenu <script> 20.Top.T<Tab>abc :let g:x = 1<CR>
300amenu <silent> 0 Foo :let g:y = 2<CR>
menu 20 Top.x.y
300anoremenu <special> PopUp.Bar.Baz gg
echo execute('tlmenu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu 10.20 Top.-sep- :let g:x = 1<CR>
imenu icon=foo.png 10 Top.A\ B :let g:y = 2<CR>
tmenu 3.4.5.6.7.8.9.1.2.3.4 Top.A\ B tip two
xnoremenu <special> Foo.Bar ihello<Esc>
echo S(menu_info('', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu Top.&File.&Save "agP
300omenu <special> PopUp.Bar.Baz text <lt>x>
menu enable Foo.Bar.Qux
noremenu <silent> 20.Foo.-1- <Nop>
0tmenu icon=foo.png Top.-sep- tip two
inoremenu icon=foo.png 5.5.5 Foo "agP
echo S(menu_get('Z', 'v'))
echo S(menu_info('', 'a'))
echo S(menu_get('', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlmenu <script> PopUp.Foo ihello<Esc>
tunmenu Foo.Nope
menu Foo.Baz
cunmenu Nope
imenu disable Top.A\.B
echo S(menu_get('PopUp', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0tlnoremenu <silent> <script> Top.T<Tab>abc ix<Esc>
onoremenu <special> 10 Top.&File.&Save text <lt>x>
300vmenu <silent> <script> 0 Top.&File.&Save :let g:x = 1<CR>
emenu c Foo.Baz
imenu icon=foo.png 0 Top.&File.&Save gg
vnoremenu 10 Top.x.y ihello<Esc>
echo execute('amenu Top.&File')
execute "normal! $"
emenu v Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu <silent> 10 Foo.Bar.Qux <Cmd>let g:z = 3<CR>
emenu Foo.Bar.Qux
0cmenu <script> Top.A\ B <C-W>w
7imenu <silent> <script> 10 Z.b.c ihello<Esc>
menu! enable Top.A\.B
echo S(menu_info('Top.x', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu <script> 10 Foo.Bar :let g:x = 1<CR>
snoremenu <special> 5.5.5 PopUp.Bar.Baz :let g:x = 1<CR>
execute "normal! \<C-V>jl"
emenu s Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu Top.&File.&Open<Tab>^O
echo execute('vmenu Foo')
echo S(menu_get('Top.&File', 'a'))
echo S(menu_get('Z', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0menu <special> Top.-sep- "agP
imenu enable Top.&File.&Save
imenu enable PopUp.Bar.Baz
execute "normal! V"
2emenu Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu Foo.Baz <Cmd>let g:z = 3<CR>
0anoremenu Z.a :let g:y = 2<CR>
300onoremenu Top.A\ B gg
0onoremenu <silent> Foo.Bar :let g:y = 2<CR>
menu! 5.5.5 Top.&File.&Open<Tab>^O gg
imenu <silent> <script> Foo.Bar.Qux text <lt>x>
echo S(menu_get('Foo.Bar.Qux', '!'))
echo execute('omenu Top.&File')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu icon=foo.png 20.Top.&File.&Save <C-W>w
onoremenu icon=foo.png 10 Top.T<Tab>abc <C-W>w
emenu o Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu PopUp.Foo :let g:x = 1<CR>
vmenu disable Foo.Bar
menutranslate Top.x y
300onoremenu icon=foo.png Top.x.y <Nop>
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu Top.A\.B
execute "normal! $"
emenu s PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('imenu Foo.Bar.Qux')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu <special> 5.5.5 Top.&File.&Save <Cmd>let g:z = 3<CR>
2emenu s Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.&File'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tunmenu PopUp.Bar.Baz
0amenu Top.x.y <Nop>
tunmenu Foo
emenu Foo.Nope
tunmenu Top.x.y
7vnoremenu <silent> Foo.Bar "agP
echo execute('menu! ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! <script> 3.4.5.6.7.8.9.1.2.3.4 Foo.Ba&r gg
echo S(menu_get('Top', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300cmenu Top.A\.B ix<Esc>
tlmenu <silent> <script> 20.Foo.Ba&r :let g:x = 1<CR>
echo S(menu_info('Foo.Bar.Qux', 'o'))
execute "normal! wvl"
emenu o Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu <silent> 20.Top.&File.&Open<Tab>^O ihello<Esc>
7menu! 1000 Z.b.c text <lt>x>
execute "normal! \<C-V>jl"
1,2emenu Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('PopUp', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu PopUp.Foo :let g:y = 2<CR>
emenu Top.A\.B
echo S(menu_info('Top.x', 'o'))
echo S(menu_get('Nope', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! <silent> 10.20 Top.-sep- ix<Esc>
menu 20 PopUp.Foo
echo execute('imenu Top.A B')
echo S(menu_get('Top.x', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300menu! <silent> Foo.Ba&r :let g:x = 1<CR>
menutranslate
cnoremenu Foo.Bar.Qux ix<Esc>
omenu Foo.Bar ix<Esc>
300snoremenu Foo.Ba&r :let g:x = 1<CR>
execute "normal! wvl"
emenu Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
1,2emenu i Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
snoremenu <silent> <script> 5.5.5 Top.&&Amp <Cmd>let g:z = 3<CR>
noremenu <silent> <script> PopUp.Foo <Cmd>let g:z = 3<CR>
echo S(menu_info('Nope', '!'))
execute "normal! gg$v"
emenu PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! \<C-V>jl"
emenu i Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0tmenu Z.a a tip
echo execute('menu! Foo.Bar')
echo S(menu_get('Nope'))
1,3emenu Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu .x
noremenu 1000 Top.&&Amp gg
sunmenu Top.-sep-
7noremenu! <silent> 1000 Top.T<Tab>abc ix<Esc>
echo S(menu_get('Nope', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cnoremenu icon=foo.png ]Hidden.x text <lt>x>
unmenu! Top.T<Tab>abc
nmenu disable Top.&File.&Open<Tab>^O
tlnoremenu <script> 10 Top.x.y text <lt>x>
menutranslate Foo Fu
emenu o Foo.Nope
1,3emenu i Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! $"
%emenu n Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! \<C-V>jl"
emenu i Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0nnoremenu <script> 10 Top.T<Tab>abc gg
7tlmenu <special> Foo.Ba&r gg
snoremenu <silent> 3.4.5.6.7.8.9.1.2.3.4 Top.&File.&Save :let g:y = 2<CR>
inoremenu 10.20 Top.&&Amp "agP
echo S(menu_get('Z', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu disable Foo
0xnoremenu <special> 5.5.5 Z.a ix<Esc>
tlunmenu Top.A\.B
echo S(menu_info('Foo.Bar', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! disable Top.-sep-
echo S(menu_info('', 'x'))
2emenu o Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
1,2emenu o Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300vnoremenu <silent> Top.x.y "agP
echo S(menu_get('Z'))
execute "normal! wvl"
1,2emenu v Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo.Bar', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0tmenu <silent> Top.A\.B a tip
vmenu Top.&&Amp
0menu <script> PopUp.Foo <Cmd>let g:z = 3<CR>
7vnoremenu <script> Foo.-1- <Nop>
echo S(menu_get('Foo', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300noremenu <silent> Foo.Baz ihello<Esc>
tunmenu Foo.Bar.Qux
echo execute('smenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0nnoremenu ]Hidden.x text <lt>x>
emenu t Top.-sep-
echo S(menu_get('Top', 'o'))
echo S(menu_info('PopUp', 'x'))
echo S(menu_get('Top.&File', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu icon=foo.png Top.A\ B <C-W>w
7noremenu! icon=foo.png Foo.Ba&r :let g:x = 1<CR>
0tmenu Top.&File.&Save tip two
300snoremenu <silent> <script> Foo.Bar.Qux :let g:x = 1<CR>
emenu n Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top.x', 'c'))
echo execute('imenu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! <silent> <script> 10.20 Z.a <Cmd>let g:z = 3<CR>
menu! <silent> 5.5.5 Z.a text <lt>x>
unmenu! PopUp.Foo
execute "normal! \<C-V>jl"
1,3emenu o Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('menu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0imenu 3.4.5.6.7.8.9.1.2.3.4 Z.b.c <C-W>w
emenu Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.x', 'x'))
%emenu o Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0smenu <script> 20.Top.&File.&Save <Cmd>let g:z = 3<CR>
amenu 3.4.5.6.7.8.9.1.2.3.4 Z.a gg
0nmenu <special> 1000 Top.T<Tab>abc <Nop>
xnoremenu 3.4.5.6.7.8.9.1.2.3.4 Z.a ihello<Esc>
menu! disable Foo.Baz
300smenu Foo.Baz :let g:x = 1<CR>
execute "normal! j"
1,2emenu v Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300tlnoremenu icon=foo.png Top.T<Tab>abc ix<Esc>
1,3emenu Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Z', 'i'))
execute "normal! j"
1,2emenu s Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vunmenu Foo
vnoremenu <script> 0 Foo.Ba&r gg
echo S(menu_get('Top.&File', 'i'))
echo execute('menu! Top.x')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tunmenu Top.&File.&Open<Tab>^O
imenu disable Top.A\ B
noremenu Top.A\ B
tlnoremenu <script> 10.20 Top.&&Amp "agP
nmenu 3.4.5.6.7.8.9.1.2.3.4 Top.A\.B ix<Esc>
echo execute('smenu Top.x')
echo S(menu_info('Foo', 'o'))
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300nmenu <script> 0 Foo.Ba&r gg
menutranslate
echo S(menu_get('Nope', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! icon=foo.png 5.5.5 Z.b.c text <lt>x>
imenu Top.x.y :let g:y = 2<CR>
echo S(menu_info('Foo.Bar.Qux', 's'))
%emenu c Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu 3.4.5.6.7.8.9.1.2.3.4 PopUp.Bar.Baz "agP
onoremenu <silent> Foo.Ba&r <Nop>
cnoremenu <special> 10.20 Foo.Bar.Qux <Cmd>let g:z = 3<CR>
echo execute('vmenu Foo.Bar.Qux')
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu icon=foo.png 5.5.5 Z.a text <lt>x>
emenu s Foo.Baz
nmenu 20 Foo.Baz
300cmenu icon=foo.png Top.&File.&Save <Nop>
emenu c Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu disable Foo.Bar.Qux
emenu c Top
0inoremenu <script> Foo.-1- <Nop>
anoremenu <silent> 0 Top.&File.&Open<Tab>^O ix<Esc>
emenu i Top.T<Tab>abc
xunmenu 
1,2emenu Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu 0 PopUp.Bar.Baz :let g:y = 2<CR>
300cmenu Top.T<Tab>abc :let g:x = 1<CR>
xunmenu Top.&&Amp
7tlmenu <script> 5.5.5 Z.a <Cmd>let g:z = 3<CR>
inoremenu Top.-sep- <Nop>
tmenu <silent> <script> 10 Top.&&Amp tip two
echo execute('nmenu Top')
echo S(menu_get('Z', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
snoremenu <silent> <script> 20.Z.b.c <C-W>w
0menu <special> Foo.Bar text <lt>x>
vunmenu Foo.Ba&r
echo S(menu_get('Foo.Bar', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7vmenu Top.-sep- <C-W>w
imenu <special> 20.Foo.Bar <Nop>
echo S(menu_get('Top.A B', 'c'))
echo S(menu_info('PopUp', ''))
echo execute('tmenu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu 5.5.5 PopUp.Bar.Baz ix<Esc>
7inoremenu <silent> PopUp.Foo <Nop>
echo execute('menu Z')
echo S(menu_info('Foo', 't'))
execute "normal! j"
emenu Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7tlmenu <silent> Top.A\.B :let g:x = 1<CR>
300onoremenu icon=foo.png 0 Foo.Bar.Qux ihello<Esc>
execute "normal! $"
1,2emenu s Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Foo', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0cmenu icon=foo.png Foo.-1- :let g:y = 2<CR>
300menu 1000 Foo.-1- gg
execute "normal! V"
%emenu o Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vunmenu Z.b.c
emenu s Top.A\ B
tlunmenu Foo.Bar.Qux
amenu 20.Top.A\ B :let g:y = 2<CR>
echo S(menu_get('Z', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7snoremenu Foo.Bar.Qux <Cmd>let g:z = 3<CR>
echo S(menu_info('Foo', 'o'))
echo execute('nmenu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7nmenu Top.T<Tab>abc text <lt>x>
smenu <script> 3.4.5.6.7.8.9.1.2.3.4 Top.A\.B gg
300vmenu <silent> 10.20 Foo.-1- text <lt>x>
tlnoremenu <script> 20.Z.a <C-W>w
tmenu <silent> 5.5.5 Top.-sep- a tip
7nnoremenu Top.A\ B gg
echo execute('smenu Nope')
echo S(menu_get('Top', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0onoremenu <special> 0 Top.T<Tab>abc "agP
7xmenu <silent> <script> Top.&File.&Open<Tab>^O :let g:y = 2<CR>
echo S(menu_get('Top', 's'))
echo S(menu_get('Nope'))
echo S(menu_get('PopUp', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu 20.Z.a gg
cnoremenu 10.20 Foo.-1- gg
vmenu Top.x.y
noremenu <special> 20.PopUp.Foo text <lt>x>
anoremenu 10.20 ]Hidden.x <C-W>w
smenu <silent> 1000 Foo.Baz ihello<Esc>
echo S(menu_get('Top.A B'))
execute "normal! $"
emenu s Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7vnoremenu <silent> <script> Foo.Bar text <lt>x>
noremenu <silent> Foo.Bar.Qux :let g:x = 1<CR>
menu! 3.4.5.6.7.8.9.1.2.3.4 Top.-sep- text <lt>x>
vmenu disable Top.T<Tab>abc
menu 20 Foo.Baz
echo S(menu_get('Top.A B', 'c'))
echo S(menu_get('Nope', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate Bar B\ ar
menu! <silent> 10 Top.&&Amp text <lt>x>
7snoremenu Top.&&Amp ihello<Esc>
echo S(menu_get('', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu enable Foo.Bar.Qux
echo S(menu_info('', 'v'))
echo S(menu_get('Nope'))
echo S(menu_info('Nope', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu 20.Foo text <lt>x>
7omenu 0 Foo <C-W>w
menu! enable Top.&File.&Open<Tab>^O
omenu PopUp.Bar.Baz <Cmd>let g:z = 3<CR>
2emenu o Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu Foo.Ba&r :let g:y = 2<CR>
cunmenu 
onoremenu <silent> Foo.-1- <C-W>w
nmenu disable Top.&&Amp
execute "normal! j"
1,2emenu c Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('', 'i'))
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu <silent> 5.5.5 Foo.-1- gg
tmenu 1000 Top.A\.B a tip
xunmenu Top.&File.&Open<Tab>^O
echo execute('imenu Foo.Bar')
echo S(menu_info('Foo.Bar', 'o'))
echo execute('cmenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7snoremenu <silent> 10.20 Top.A\ B :let g:y = 2<CR>
nmenu Nope
7inoremenu <silent> Top.&File.&Open<Tab>^O "agP
nunmenu Z.b.c
300tlmenu Top.x.y gg
tlnoremenu <silent> <script> 10 Top.-sep- ix<Esc>
echo S(menu_get('Foo'))
execute "normal! $"
emenu Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('omenu Foo.Bar')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! enable Foo
aunmenu PopUp.Bar.Baz
menu Top.&&Amp
noremenu Top.A\ B
execute "normal! wvl"
2emenu i Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! $"
emenu o Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7nmenu <silent> Foo.Ba&r <Cmd>let g:z = 3<CR>
menu! <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Foo gg
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu <silent> <script> Top.-sep- <Nop>
iunmenu Foo.Baz
vmenu enable Foo.Nope
vmenu <silent> <script> 0 Z.b.c gg
menutranslate x
echo S(menu_get('Nope', ''))
echo S(menu_get('Z', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu 10.20 ]Hidden.x text <lt>x>
snoremenu <silent> 10.20 Foo.Bar text <lt>x>
execute "normal! gg$v"
emenu n Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlnoremenu icon=foo.png 20.Top.&File.&Open<Tab>^O :let g:x = 1<CR>
amenu enable Top.x.y
cmenu <special> 20.Top.&File.&Save <Nop>
iunmenu Top.T<Tab>abc
unmenu Top.x.y
imenu <script> 10.20 Top.-sep- :let g:x = 1<CR>
execute "normal! V"
2emenu s Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu icon=foo.png 0 Foo.Baz :let g:x = 1<CR>
tunmenu Foo.Nope
snoremenu <silent> 0 ]Hidden.x gg
echo S(menu_get('', 'c'))
echo S(menu_get('Top.x', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu Foo.Nope
0nnoremenu Foo.Bar.Qux ix<Esc>
emenu o Foo.Nope
echo execute('cmenu Foo.Bar')
echo S(menu_get('Top.A B'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 1000 Top.-sep- ihello<Esc>
300anoremenu 10.20 Top.&File.&Open<Tab>^O ix<Esc>
aunmenu Top.T<Tab>abc
echo S(menu_info('Foo', ''))
execute "normal! $"
emenu o Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu enable Top.&&Amp
echo S(menu_get(''))
execute "normal! wvl"
2emenu c Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7amenu 1000 Foo.-1- <C-W>w
noremenu .x
xnoremenu <special> 10.20 PopUp.Bar.Baz ihello<Esc>
snoremenu 5.5.5 Top.-sep- <Cmd>let g:z = 3<CR>
echo S(menu_get('Top.x', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu disable Foo.Ba&r
cnoremenu 10.20 Top.A\ B gg
execute "normal! $"
emenu Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! 20.Z.b.c :let g:y = 2<CR>
menu! enable Top.&&Amp
tlunmenu Z.b.c
300xmenu <special> ]Hidden.x text <lt>x>
7imenu Foo.-1- <C-W>w
noremenu <silent> 3.4.5.6.7.8.9.1.2.3.4 Top.T<Tab>abc :let g:x = 1<CR>
echo S(menu_info('Foo', 't'))
echo S(menu_info('Foo', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
ounmenu Foo.Nope
nmenu 20 Foo
7noremenu 5.5.5 PopUp.Bar.Baz text <lt>x>
noremenu! Top.A\ B ihello<Esc>
300imenu icon=foo.png Foo.Bar.Qux <C-W>w
nmenu enable Foo.Baz
echo S(menu_get('Nope', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7tlmenu <silent> <script> Top.&File.&Open<Tab>^O <Cmd>let g:z = 3<CR>
0anoremenu <special> Z.a :let g:x = 1<CR>
echo S(menu_get('PopUp'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu <script> 10 Top.&File.&Open<Tab>^O text <lt>x>
nmenu icon=foo.png 5.5.5 PopUp.Foo ix<Esc>
nnoremenu <silent> <script> Foo.Ba&r "agP
cmenu 0 Top.&File.&Open<Tab>^O :let g:y = 2<CR>
sunmenu Foo.-1-
echo S(menu_info('Nope', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300smenu 20.Top.-sep- :let g:x = 1<CR>
menu Foo
0tmenu <script> PopUp.Foo a tip
amenu disable Foo
menu 20 PopUp.Foo
echo S(menu_get('Top.A B'))
echo S(menu_get('PopUp'))
execute "normal! gg$v"
1,2emenu s Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu <script> Top.x.y a tip
7cnoremenu Foo.Ba&r "agP
cnoremenu <special> 5.5.5 Foo.Baz <C-W>w
sunmenu Top.&File.&Save
echo S(menu_get('Nope', ''))
execute "normal! $"
emenu s Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu Foo.Baz :let g:x = 1<CR>
cnoremenu <silent> Top.A\.B ix<Esc>
300menu <silent> <script> Foo "agP
7nnoremenu <special> Foo.Bar "agP
onoremenu <special> 3.4.5.6.7.8.9.1.2.3.4 Top.A\.B <C-W>w
echo S(menu_info('', ''))
echo S(menu_info('Top.A B', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vunmenu Foo
0menu! <special> 5.5.5 PopUp.Bar.Baz <Nop>
0cnoremenu <silent> <script> Top.A\ B text <lt>x>
cunmenu Nope
amenu 20 Top.x.y
emenu x Top.T<Tab>abc
echo S(menu_get('Top.A B'))
echo S(menu_info('Foo.Bar', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu 20 PopUp.Bar.Baz
echo S(menu_get('Top'))
execute "normal! j"
2emenu v PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.&File', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu v Foo.Bar.Nope
0noremenu icon=foo.png 0 Top.-sep- :let g:y = 2<CR>
echo S(menu_info('Top.A B', 'tl'))
execute "normal! \<C-V>jl"
%emenu Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! wvl"
1,2emenu o Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300tlmenu <silent> PopUp.Foo gg
echo S(menu_get('Top.x'))
echo S(menu_get('PopUp', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu v Top.A\.B
unmenu PopUp.Foo
cmenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Top.-sep- "agP
0imenu icon=foo.png Top.&File.&Save "agP
execute "normal! j"
emenu n Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.&File', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu disable Foo.-1-
echo execute('tlmenu Top.x')
execute "normal! wvl"
emenu Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300xmenu <silent> <script> Foo.Baz :let g:x = 1<CR>
vunmenu Z.a
menu 20.]Hidden.x :let g:y = 2<CR>
7xmenu 0 PopUp.Bar.Baz "agP
emenu n Top.A\ B
echo execute('amenu Foo.Bar')
emenu c PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu ]Hidden.x
tlnoremenu <special> 1000 PopUp.Foo <Cmd>let g:z = 3<CR>
nnoremenu <special> 1000 Top.&File.&Open<Tab>^O gg
echo S(menu_info('', 'v'))
echo S(menu_get('Top.&File', 't'))
1,3emenu Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cunmenu Foo
amenu icon=foo.png Z.a ihello<Esc>
7cnoremenu <special> 10 PopUp.Bar.Baz gg
nmenu disable Z.b.c
echo S(menu_get('Top.x', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cunmenu 
cunmenu Foo.Ba&r
smenu <silent> 5.5.5 Z.b.c text <lt>x>
noremenu icon=foo.png Top.&File.&Save ix<Esc>
0snoremenu <special> Foo.Bar.Qux :let g:x = 1<CR>
echo execute('amenu Foo.Bar')
echo S(menu_get('Top.A B', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu <script> 1000 Top.T<Tab>abc <Cmd>let g:z = 3<CR>
menu! enable Z.a
vunmenu Top
300menu! <silent> <script> Foo.-1- :let g:y = 2<CR>
noremenu! <script> 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar :let g:x = 1<CR>
echo S(menu_info('Foo.Bar', 'i'))
echo execute('imenu Top.A B')
echo S(menu_get('PopUp', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0vnoremenu 3.4.5.6.7.8.9.1.2.3.4 Top.T<Tab>abc <Cmd>let g:z = 3<CR>
echo S(menu_get('Top.A B', ''))
echo S(menu_info('Z', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0nnoremenu <silent> Foo.Ba&r ihello<Esc>
xnoremenu Top.T<Tab>abc "agP
menu! Foo.Ba&r <C-W>w
echo S(menu_get('PopUp', '!'))
echo S(menu_get('Z'))
execute "normal! wvl"
1,3emenu v Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu <special> 5.5.5 Top.T<Tab>abc text <lt>x>
0cmenu 3.4.5.6.7.8.9.1.2.3.4 Z.a <Nop>
7imenu <silent> PopUp.Foo <C-W>w
7nmenu <special> Foo.Bar gg
execute "normal! $"
2emenu n Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('nmenu Nope')
echo S(menu_info('Top.&File', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu Top.x.y
0nnoremenu <silent> Top.&File.&Open<Tab>^O gg
300noremenu! 0 PopUp.Bar.Baz "agP
unmenu! Top.T<Tab>abc
300nmenu <special> Foo.Ba&r "agP
echo S(menu_get('', 'i'))
execute "normal! gg$v"
1,2emenu s Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
aunmenu Top.&&Amp
0smenu ]Hidden.x <Nop>
echo S(menu_get('Foo.Bar', '!'))
echo S(menu_get('Top.x', 't'))
echo S(menu_get('Nope', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu 10 Foo.Bar <Nop>
0xnoremenu 0 Foo.Bar <Cmd>let g:z = 3<CR>
cunmenu Top.&File.&Save
0cmenu 5.5.5 Top.x.y ihello<Esc>
xunmenu 
xnoremenu <silent> <script> Foo.-1- gg
echo S(menu_get('Top.x', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu <silent> <script> 1000 Foo.-1- ix<Esc>
noremenu 20.Top.x.y :let g:y = 2<CR>
0menu <script> Top.x.y <C-W>w
0noremenu! <script> Top.A\ B <Nop>
tmenu <silent> <script> Top.-sep- a tip
amenu Foo.Bar
execute "normal! $"
emenu n Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Foo', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7omenu Z.b.c gg
300vnoremenu <silent> <script> 1000 Foo.Baz ix<Esc>
300xnoremenu PopUp.Foo ix<Esc>
0snoremenu Foo.Bar.Qux <C-W>w
sunmenu Z.a
xmenu 10 Foo.Ba&r <C-W>w
echo execute('amenu ')
echo S(menu_info('Top', 'i'))
echo S(menu_get('Foo.Bar'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu icon=foo.png Foo.Ba&r <Nop>
cmenu <script> Foo ix<Esc>
7onoremenu 10.20 Foo.Baz <Nop>
tunmenu Top.A\ B
menu enable 
execute "normal! $"
%emenu n Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7inoremenu <special> Top.&&Amp ix<Esc>
cmenu PopUp.Bar.Baz text <lt>x>
aunmenu Top.A\ B
emenu c PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlnoremenu icon=foo.png Z.a ihello<Esc>
tlnoremenu 0 Top.&&Amp :let g:x = 1<CR>
0snoremenu 10.20 Foo.Baz text <lt>x>
menutranslate Top.x y
echo S(menu_info('Top', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! enable Top
0nnoremenu Top.A\ B "agP
echo S(menu_get('Top.x', 'tl'))
execute "normal! gg$v"
emenu Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('menu! Z')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu icon=foo.png 1000 Foo.Bar "agP
vmenu <special> 0 ]Hidden.x ix<Esc>
echo S(menu_get('Foo', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
ounmenu Top.A\.B
nmenu disable Top.A\ B
7amenu 10 Foo.-1- ihello<Esc>
0menu icon=foo.png Foo.Ba&r ix<Esc>
echo S(menu_get('Top.&File', 't'))
echo S(menu_get('Nope', 't'))
echo S(menu_get('Foo.Bar', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu <silent> <script> 10.20 Top.x.y <Cmd>let g:z = 3<CR>
echo S(menu_get('Top.x'))
echo S(menu_info('Top.x', ''))
execute "normal! $"
1,2emenu o Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 Foo.Nope
amenu <script> Top.&File.&Open<Tab>^O ix<Esc>
7cnoremenu <script> Top.A\ B :let g:x = 1<CR>
noremenu! <special> 20.Foo.Baz gg
menu! Foo.-1-
echo execute('amenu Top.A B')
echo S(menu_get('Foo.Bar.Qux', '!'))
echo S(menu_info('Top.A B', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! <script> Foo.-1- <Cmd>let g:z = 3<CR>
echo S(menu_get('Foo.Bar'))
echo execute('menu! PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu <silent> <script> 1000 Foo.-1- "agP
amenu disable Foo.Bar.Qux
300vnoremenu <script> ]Hidden.x ix<Esc>
0noremenu! <silent> <script> Foo.-1- gg
echo execute('nmenu Top.&File')
echo S(menu_get('', ''))
echo S(menu_info('Foo.Bar.Qux', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu <special> Foo.Bar.Qux text <lt>x>
unmenu! Top.&File.&Save
tlnoremenu <silent> <script> 1000 Foo.-1- gg
echo execute('cmenu PopUp')
echo S(menu_info('Foo.Bar', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu 5.5.5 Top.&&Amp a tip
0menu <special> 10 Top.-sep- ihello<Esc>
0tlmenu <silent> Z.b.c ix<Esc>
tmenu 10.20 Foo.-1- tip two
300tlmenu <script> 3.4.5.6.7.8.9.1.2.3.4 Top.-sep- <Nop>
echo S(menu_get('Top.&File', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7tlnoremenu <silent> <script> Top.-sep- <Nop>
echo S(menu_info('PopUp', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7inoremenu 3.4.5.6.7.8.9.1.2.3.4 ]Hidden.x text <lt>x>
sunmenu Top.A\ B
amenu <silent> 3.4.5.6.7.8.9.1.2.3.4 Top.-sep- text <lt>x>
imenu 20.Top.A\ B ihello<Esc>
sunmenu Z.b.c
echo execute('tmenu Top.A B')
echo S(menu_info('Foo', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu disable Top
nunmenu Top.A\.B
cnoremenu icon=foo.png 0 Top.-sep- gg
imenu <script> Top.-sep- gg
menu! <silent> 10 Top.A\.B <C-W>w
echo S(menu_get('Nope', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu Foo.Nope
imenu <script> 20.]Hidden.x :let g:x = 1<CR>
7omenu Top.&File.&Save "agP
echo S(menu_get('Top.A B', 'a'))
echo execute('nmenu PopUp')
echo S(menu_info('Foo.Bar', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate Top.x y
echo execute('menu! Foo')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300tlmenu <special> 10 Foo.-1- :let g:x = 1<CR>
vnoremenu Top.-sep- ix<Esc>
menu enable Foo
nmenu 20.PopUp.Foo ihello<Esc>
echo S(menu_info('Foo.Bar.Qux', 'o'))
emenu o Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu t Top.T<Tab>abc
300snoremenu Z.a <C-W>w
300snoremenu icon=foo.png 0 Top.&File.&Open<Tab>^O :let g:y = 2<CR>
7anoremenu <silent> Foo gg
300cmenu <silent> Foo :let g:x = 1<CR>
execute "normal! \<C-V>jl"
2emenu Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu Top.&File.&Save <C-W>w
menu! <silent> <script> 20.Foo.Bar.Qux ihello<Esc>
nnoremenu Z.b.c <Nop>
echo S(menu_get('Foo.Bar.Qux', 's'))
execute "normal! \<C-V>jl"
1,2emenu i PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.x', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0menu! <silent> Top.&&Amp <C-W>w
echo S(menu_info('Foo.Bar.Qux', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0cmenu <script> Top.x.y <Nop>
tunmenu *
menu 20 Foo
300xmenu icon=foo.png 10 Top.&&Amp ihello<Esc>
menu! enable Top.-sep-
emenu Nope
echo S(menu_get('Top.x', 'n'))
echo S(menu_get(''))
execute "normal! V"
emenu c Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Top.A\.B <C-W>w
unmenu ]Hidden.x
noremenu! <silent> PopUp.Foo "agP
menu disable Foo.Bar.Qux
execute "normal! wvl"
emenu s Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Nope', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! enable Z.b.c
imenu <special> 10.20 Foo.Bar.Qux :let g:x = 1<CR>
echo S(menu_get('Foo.Bar.Qux', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xunmenu Foo.-1-
menu 10.20 Foo.Baz :let g:y = 2<CR>
tlnoremenu Foo.Baz <Cmd>let g:z = 3<CR>
vmenu Z.a <Nop>
300menu! Top.A\.B <Cmd>let g:z = 3<CR>
300vnoremenu 0 Top.T<Tab>abc ix<Esc>
echo execute('menu Top.A B')
echo S(menu_get('Top', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
onoremenu Top.&File.&Save :let g:y = 2<CR>
vmenu Top.x.y
nmenu Foo.-1- <C-W>w
7vmenu <script> Foo ihello<Esc>
smenu 20.Top.&File.&Open<Tab>^O "agP
tlmenu Top.A\ B "agP
echo S(menu_get('Top.&File'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu <silent> 5.5.5 Z.a gg
echo S(menu_get('', ''))
emenu s Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu icon=foo.png Z.a gg
emenu t Top.&&Amp
imenu icon=foo.png 5.5.5 Z.a <Cmd>let g:z = 3<CR>
7amenu icon=foo.png Top.-sep- :let g:x = 1<CR>
execute "normal! j"
emenu Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! gg$v"
1,2emenu i Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo.Bar', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0xnoremenu icon=foo.png Z.a "agP
echo S(menu_get('Foo.Bar', 'o'))
echo S(menu_info('Nope', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
snoremenu 3.4.5.6.7.8.9.1.2.3.4 PopUp.Bar.Baz <C-W>w
300amenu 5.5.5 Top.A\ B :let g:x = 1<CR>
300inoremenu Top.x.y <Nop>
0smenu <silent> 10.20 Foo.Baz :let g:y = 2<CR>
xnoremenu icon=foo.png 5.5.5 Top.A\ B :let g:x = 1<CR>
7noremenu <silent> 10 Top.-sep- <C-W>w
echo execute('smenu Top')
execute "normal! V"
2emenu Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu icon=foo.png 10.20 Z.a ihello<Esc>
tlnoremenu <silent> 10.20 ]Hidden.x ix<Esc>
echo S(menu_get('Top.&File'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0amenu Foo.Baz :let g:x = 1<CR>
0inoremenu <silent> 10.20 Top.&File.&Open<Tab>^O gg
iunmenu Nope
0vnoremenu Top.x.y <Nop>
iunmenu Top.&File.&Open<Tab>^O
echo S(menu_get('Nope', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu disable Top.T<Tab>abc
nmenu enable .x
cnoremenu 1000 Top.A\.B ihello<Esc>
vnoremenu 10.20 Foo.Bar text <lt>x>
anoremenu icon=foo.png Z.a "agP
300tlnoremenu <silent> 0 Top.&&Amp ix<Esc>
echo S(menu_info('Top', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu! Foo.Nope
xnoremenu <silent> Top.-sep- "agP
1,3emenu o Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('PopUp'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300noremenu icon=foo.png Foo gg
menutranslate &File &Fichier
0snoremenu <silent> 20.Foo.Ba&r <Cmd>let g:z = 3<CR>
sunmenu Foo.Bar.Nope
0omenu Top.-sep- <Nop>
echo S(menu_get('Foo.Bar.Qux', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0menu Top.&File.&Save ix<Esc>
300tlmenu Foo.Baz :let g:y = 2<CR>
nunmenu PopUp.Foo
echo S(menu_info('Top.A B', 'c'))
execute "normal! $"
emenu i Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! V"
%emenu n Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu 20.Top.&File.&Open<Tab>^O ihello<Esc>
menu! enable Top.x.y
0vmenu Top.-sep- <C-W>w
echo S(menu_get('PopUp', 'tl'))
echo S(menu_get('Top', 's'))
execute "normal! gg$v"
emenu v Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu disable Z.b.c
unmenu Foo.Nope
echo S(menu_get('Nope', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu <script> 10.20 Top.&File.&Open<Tab>^O :let g:y = 2<CR>
cmenu <special> 10.20 PopUp.Foo "agP
tmenu <script> Foo.Bar tip two
cmenu icon=foo.png 10 Foo ix<Esc>
0xmenu icon=foo.png 20.Z.b.c text <lt>x>
vmenu <special> 3.4.5.6.7.8.9.1.2.3.4 Top.&&Amp <Nop>
echo S(menu_info('Foo', 'i'))
echo S(menu_get('PopUp'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! disable Top.T<Tab>abc
0xmenu <script> Top.&File.&Open<Tab>^O <C-W>w
noremenu! 0 Top.x.y <Nop>
emenu o Top
echo execute('vmenu Nope')
2emenu n Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0omenu 3.4.5.6.7.8.9.1.2.3.4 Top.A\ B text <lt>x>
300vnoremenu <silent> Top.T<Tab>abc "agP
unmenu! Top.A\.B
nmenu 20 Foo.-1-
7omenu <silent> Top.&File.&Open<Tab>^O <Cmd>let g:z = 3<CR>
emenu n Z.a
execute "normal! j"
%emenu s PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! \<C-V>jl"
1,3emenu v Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu Foo.Bar
echo S(menu_get('Top'))
echo execute('menu! Top.&File')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu <silent> 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar gg
menu 20 Foo.Bar.Nope
ounmenu Foo
tmenu <silent> <script> 20.Foo.Bar a tip
echo S(menu_get('Foo.Bar'))
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu t Z.a
emenu o Top.-sep-
vmenu 5.5.5 Foo <Nop>
7vmenu <silent> 0 Top.T<Tab>abc <Nop>
0tmenu icon=foo.png PopUp.Foo tip two
echo S(menu_info('Top.&File', 't'))
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu <silent> 10 Top.-sep- :let g:x = 1<CR>
300noremenu <special> Foo <Nop>
amenu disable Foo.Baz
menutranslate clear
0onoremenu <special> Top.&File.&Save :let g:x = 1<CR>
echo S(menu_get('Top.x'))
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu ]Hidden.x
7smenu 20.Top.&File.&Save gg
7snoremenu Top.-sep- <Nop>
0menu! ]Hidden.x :let g:y = 2<CR>
300smenu <script> Top.A\.B <C-W>w
echo S(menu_get('Z', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0menu <silent> ]Hidden.x "agP
2emenu v Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('PopUp', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu disable Z.b.c
menu disable Foo.Baz
inoremenu <silent> <script> 20.Top.&&Amp :let g:y = 2<CR>
execute "normal! \<C-V>jl"
2emenu c Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.&File', 'i'))
execute "normal! $"
2emenu Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0inoremenu <script> Z.a ihello<Esc>
7anoremenu <silent> Foo.Baz text <lt>x>
execute "normal! \<C-V>jl"
emenu c Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0nmenu <special> 5.5.5 Top.&&Amp <C-W>w
7omenu <special> PopUp.Foo :let g:x = 1<CR>
xnoremenu <special> Top.&File.&Save "agP
0smenu icon=foo.png Top.T<Tab>abc :let g:x = 1<CR>
7noremenu <silent> <script> 5.5.5 Z.a :let g:x = 1<CR>
echo S(menu_info('Top.A B', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
iunmenu PopUp.Bar.Baz
7snoremenu <script> 10.20 Z.a :let g:x = 1<CR>
tlnoremenu <silent> Top.-sep- :let g:x = 1<CR>
smenu <silent> 10 Foo.Bar <Cmd>let g:z = 3<CR>
300xmenu Top.&File.&Open<Tab>^O <Nop>
echo S(menu_info('Top', ''))
echo S(menu_get('Z', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu enable Top.x.y
xmenu 5.5.5 Foo.Bar.Qux :let g:x = 1<CR>
xmenu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Top.-sep- :let g:y = 2<CR>
vnoremenu <script> 1000 Top.T<Tab>abc gg
300menu PopUp.Bar.Baz ix<Esc>
snoremenu 20.Top.T<Tab>abc <C-W>w
echo S(menu_info('Foo.Bar.Qux', ''))
echo execute('tmenu ')
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu Z.b.c gg
menutranslate clear
menu! enable Nope
xnoremenu 0 PopUp.Foo "agP
aunmenu Top.-sep-
echo execute('tlmenu ')
echo execute('xmenu Top.x')
echo S(menu_info('Foo.Bar.Qux', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0tlmenu 0 Top.&File.&Open<Tab>^O <Nop>
7vmenu <special> 10.20 Foo gg
smenu 10.20 Top.&&Amp gg
tlmenu 5.5.5 Foo.Bar <C-W>w
tmenu <script> 10.20 PopUp.Bar.Baz a tip
echo S(menu_info('Nope', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! Top.A\.B
amenu Top.&File.&Open<Tab>^O <C-W>w
tlunmenu *
emenu s PopUp.Bar.Baz
unmenu Z.b.c
execute "normal! gg$v"
1,2emenu v Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('amenu Foo')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300smenu <script> PopUp.Foo <Nop>
cmenu <script> 10.20 Foo.Bar :let g:y = 2<CR>
onoremenu icon=foo.png 1000 Top.-sep- <Nop>
0anoremenu <silent> Top.T<Tab>abc "agP
menu! ]Hidden.x <Cmd>let g:z = 3<CR>
echo S(menu_get('Z'))
echo S(menu_info('PopUp', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cnoremenu 5.5.5 PopUp.Bar.Baz ix<Esc>
echo S(menu_info('Foo', 'n'))
echo S(menu_info('Top.A B', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nunmenu Top.T<Tab>abc
vmenu disable PopUp.Bar.Baz
snoremenu <silent> <script> Top.-sep- text <lt>x>
echo S(menu_get('Top'))
2emenu v Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu Foo.Bar.Qux
nmenu 20 Foo
echo execute('amenu Z')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! enable PopUp.Bar.Baz
imenu <silent> Foo.Bar.Qux :let g:y = 2<CR>
menu! 1000 Foo.Baz gg
tlnoremenu 10.20 Top.&&Amp <Nop>
xnoremenu <special> ]Hidden.x :let g:x = 1<CR>
echo S(menu_get('Z', 'n'))
echo S(menu_get('Nope'))
emenu n Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu Top.x.y
7xmenu Foo.Bar <C-W>w
smenu <silent> <script> 10 Top.A\ B :let g:x = 1<CR>
emenu s Foo.Ba&r
0anoremenu 10 Top.T<Tab>abc :let g:x = 1<CR>
echo S(menu_get('Top'))
emenu Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! j"
1,3emenu v Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu 1000 Foo.Ba&r text <lt>x>
0xmenu PopUp.Foo ix<Esc>
echo S(menu_get('Foo', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu <script> 1000 Top.T<Tab>abc :let g:y = 2<CR>
inoremenu 1000 Top.-sep- :let g:y = 2<CR>
echo execute('tmenu Foo')
echo execute('imenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 1000 Top.&File.&Open<Tab>^O gg
7nmenu 10.20 Foo.-1- :let g:y = 2<CR>
anoremenu icon=foo.png Foo.Ba&r :let g:y = 2<CR>
cunmenu Foo.Ba&r
vmenu Top.&File.&Save gg
0nmenu <silent> Foo.Bar <Nop>
echo execute('amenu Foo.Bar.Qux')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu enable 
amenu enable Foo
0vnoremenu <script> Foo.Bar.Qux :let g:y = 2<CR>
nnoremenu Foo.Bar :let g:y = 2<CR>
tunmenu Top.x.y
0noremenu! <silent> 0 Top.x.y ihello<Esc>
echo execute('tlmenu Top')
echo S(menu_info('Top.A B', 'c'))
echo S(menu_get('Top', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu ]Hidden.x ihello<Esc>
0xmenu <silent> 5.5.5 Z.b.c <C-W>w
echo execute('amenu Z')
echo execute('smenu ')
echo S(menu_info('Top.x', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu enable Foo.Baz
emenu c Top.&&Amp
tlnoremenu 20.PopUp.Foo <Cmd>let g:z = 3<CR>
echo S(menu_get('Z'))
echo S(menu_get('Nope', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu 0 PopUp.Bar.Baz ix<Esc>
anoremenu <special> 5.5.5 Top.T<Tab>abc ix<Esc>
execute "normal! $"
emenu n Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('imenu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu disable Top.-sep-
xmenu <special> 20.Top.A\.B <C-W>w
echo execute('vmenu Z')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
ounmenu PopUp.Foo
echo S(menu_get('Top.x', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7xnoremenu <silent> Top.A\ B ihello<Esc>
0cnoremenu <silent> <script> Z.b.c ihello<Esc>
echo S(menu_info('Foo.Bar.Qux', ''))
echo execute('smenu Top')
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu <silent> <script> 10 Foo.Ba&r gg
echo S(menu_info('Z', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu! Foo.Bar.Nope
menu <silent> 0 Top.&File.&Save gg
emenu s ]Hidden.x
xmenu <script> Top.T<Tab>abc <C-W>w
menu Foo.Baz
echo S(menu_info('Foo.Bar', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlnoremenu 5.5.5 Foo.Bar.Qux text <lt>x>
anoremenu <silent> 10.20 Top.A\ B "agP
vmenu disable PopUp.Foo
7vmenu <silent> <script> Top.&File.&Open<Tab>^O "agP
xmenu 1000 PopUp.Bar.Baz ix<Esc>
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu enable Foo.-1-
tlnoremenu 5.5.5 Foo ix<Esc>
echo S(menu_info('Top', 'c'))
echo S(menu_info('', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300vmenu Top.&File.&Save ix<Esc>
emenu x Top.x.y
echo S(menu_get('Foo.Bar', 't'))
echo execute('amenu Foo')
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu Foo.Nope
0smenu Foo.Bar "agP
tunmenu *
7tlnoremenu 10.20 Top.&File.&Save ix<Esc>
emenu Foo
echo S(menu_get('Top', '!'))
echo S(menu_get('PopUp'))
echo execute('tmenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu Foo.Bar <Nop>
echo execute('amenu Top.&File')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu c Top.T<Tab>abc
0menu ]Hidden.x :let g:x = 1<CR>
0onoremenu icon=foo.png 1000 Foo.-1- ix<Esc>
amenu disable Top.-sep-
menu! <special> 10.20 Foo.Bar ix<Esc>
imenu <silent> <script> 0 Z.b.c "agP
echo S(menu_get('', 's'))
execute "normal! j"
emenu o Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu enable Z.b.c
nunmenu Foo.Ba&r
300noremenu <silent> PopUp.Foo <Nop>
0menu 10.20 ]Hidden.x <Cmd>let g:z = 3<CR>
echo S(menu_get('Foo.Bar.Qux'))
echo S(menu_get('Foo.Bar'))
echo S(menu_info('Top.x', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu disable Foo.Bar.Qux
smenu <special> 1000 Top.A\.B :let g:y = 2<CR>
300omenu <silent> Top.T<Tab>abc ihello<Esc>
0anoremenu <silent> Top.T<Tab>abc <Nop>
7snoremenu <script> Top.A\ B <Nop>
ounmenu PopUp.Bar.Baz
echo S(menu_get('PopUp'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu! ]Hidden.x
unmenu Foo.Ba&r
echo execute('nmenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu icon=foo.png 10.20 Top.A\ B :let g:x = 1<CR>
echo S(menu_info('Top', 'tl'))
echo execute('nmenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0anoremenu PopUp.Foo :let g:x = 1<CR>
echo execute('xmenu Z')
echo S(menu_info('Top.&File', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu Foo.Ba&r
anoremenu <special> 1000 Top.-sep- ix<Esc>
vmenu enable Top.T<Tab>abc
menu disable Foo.Bar.Qux
menu disable Foo
echo S(menu_get('PopUp', 'x'))
echo S(menu_info('PopUp', 'n'))
execute "normal! $"
1,3emenu Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7amenu Foo.Bar ihello<Esc>
echo S(menu_get('Foo', 'i'))
echo S(menu_get('Top.&File', 'tl'))
echo S(menu_get('Foo.Bar', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu! Foo.Bar.Nope
echo S(menu_get('Foo.Bar', 's'))
echo S(menu_info('Z', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu <silent> 1000 Foo.-1- <Nop>
unmenu! Foo
vmenu disable Foo.Bar.Nope
echo S(menu_info('Foo.Bar.Qux', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0nnoremenu Top.&&Amp ihello<Esc>
0tlmenu <special> Foo.Baz :let g:y = 2<CR>
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu enable Foo.Bar.Nope
tlunmenu Top.x.y
ounmenu Foo.-1-
1,3emenu v PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7onoremenu <special> Top.T<Tab>abc <Nop>
echo S(menu_get('Foo.Bar.Qux', 'v'))
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu enable *
7vmenu <script> 3.4.5.6.7.8.9.1.2.3.4 Z.a :let g:y = 2<CR>
cnoremenu icon=foo.png 10.20 Foo.Ba&r :let g:x = 1<CR>
noremenu! Z.b.c text <lt>x>
cmenu <script> 5.5.5 Top.x.y <Nop>
echo execute('xmenu Top')
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu i .x
300noremenu! <script> Top.&File.&Save ix<Esc>
7tlnoremenu Top.x.y :let g:y = 2<CR>
echo S(menu_get('Foo', 'n'))
execute "normal! \<C-V>jl"
1,2emenu o Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tunmenu Top
nnoremenu <silent> <script> ]Hidden.x gg
vmenu 20.PopUp.Bar.Baz <Nop>
cunmenu .x
7tmenu Top.&File.&Save tip two
7cnoremenu Z.b.c :let g:y = 2<CR>
emenu i Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu icon=foo.png 1000 Foo :let g:y = 2<CR>
snoremenu <silent> Foo.-1- :let g:x = 1<CR>
7menu 0 Top.A\ B <Nop>
echo execute('menu Top.&File')
execute "normal! j"
2emenu s Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! <special> 5.5.5 Top.&File.&Save <Cmd>let g:z = 3<CR>
7tlnoremenu <silent> Top.x.y "agP
amenu 5.5.5 Foo.Bar text <lt>x>
300tlnoremenu icon=foo.png 10.20 Top.T<Tab>abc <Cmd>let g:z = 3<CR>
echo execute('menu! PopUp')
execute "normal! j"
1,3emenu v Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300anoremenu icon=foo.png 10 Z.a "agP
noremenu Top.&File.&Save
execute "normal! \<C-V>jl"
1,2emenu Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu disable Top.&File.&Open<Tab>^O
300tmenu PopUp.Foo tip two
vnoremenu 5.5.5 Foo :let g:y = 2<CR>
0nmenu <silent> <script> 0 Foo.Bar.Qux gg
cnoremenu <script> 1000 Top.&&Amp :let g:x = 1<CR>
echo S(menu_info('Foo', '!'))
echo S(menu_info('Foo', '!'))
echo S(menu_info('Foo', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300xmenu <script> 0 Foo.Bar ihello<Esc>
300vnoremenu 10.20 Z.a ihello<Esc>
cunmenu Foo.Ba&r
300tmenu <silent> Foo.Ba&r a tip
0cnoremenu Z.a :let g:x = 1<CR>
echo S(menu_get('Top.x', 'o'))
echo execute('vmenu Top.x')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu <silent> 10.20 Foo.-1- ix<Esc>
amenu 20 Nope
amenu 20 *
xmenu <special> 20.PopUp.Bar.Baz <C-W>w
inoremenu <silent> <script> 10.20 Foo text <lt>x>
anoremenu Foo.-1- <Nop>
echo execute('nmenu Top.x')
2emenu Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('PopUp', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0smenu 10 Top.A\.B <Cmd>let g:z = 3<CR>
echo S(menu_get('Foo.Bar', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
ounmenu Top.&File.&Save
menu! disable Top.&File.&Open<Tab>^O
7tlmenu <silent> <script> Top.&File.&Open<Tab>^O text <lt>x>
execute "normal! V"
emenu Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu t Top
execute "normal! wvl"
emenu n Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! wvl"
emenu Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('PopUp'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu <silent> 5.5.5 Top.A\ B gg
300vnoremenu 0 Foo.-1- "agP
vnoremenu <silent> Top.&&Amp <Cmd>let g:z = 3<CR>
tmenu <special> 10.20 Foo.Baz tip two
echo S(menu_info('PopUp', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlmenu 10 Z.b.c <Nop>
menu <special> 5.5.5 Foo.Bar.Qux gg
vmenu <special> 10.20 Z.b.c ix<Esc>
amenu icon=foo.png 10.20 Top.&File.&Open<Tab>^O <C-W>w
echo S(menu_get('Top.&File'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate Top.x y
anoremenu 1000 Top.T<Tab>abc :let g:y = 2<CR>
amenu 20 Nope
sunmenu Top.A\ B
echo S(menu_info('Top', 'a'))
echo S(menu_info('Top.x', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu icon=foo.png Top.&&Amp text <lt>x>
amenu enable Foo
imenu disable ]Hidden.x
amenu icon=foo.png Foo.Ba&r <C-W>w
echo S(menu_get('Top', 'x'))
echo S(menu_get('', 'c'))
echo S(menu_get('Top', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu enable Foo.Baz
300imenu <script> PopUp.Bar.Baz <Nop>
noremenu! 10 Foo.Bar gg
amenu <silent> <script> 10.20 Top.T<Tab>abc gg
execute "normal! j"
%emenu c Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate
tmenu <silent> 20.Foo.Bar.Qux tip two
nnoremenu 5.5.5 Foo ihello<Esc>
0vnoremenu <silent> Top.x.y "agP
snoremenu <silent> <script> 0 Foo.-1- text <lt>x>
echo S(menu_info('', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
snoremenu <special> 10 ]Hidden.x <C-W>w
imenu <silent> 0 PopUp.Foo :let g:x = 1<CR>
300menu 10.20 Top.T<Tab>abc <Cmd>let g:z = 3<CR>
nmenu Top.-sep-
onoremenu <special> 10.20 PopUp.Foo :let g:y = 2<CR>
tmenu 3.4.5.6.7.8.9.1.2.3.4 Top.&File.&Save a tip
echo S(menu_get('Top.&File', ''))
echo execute('amenu Foo.Bar')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
snoremenu <silent> <script> 20.Top.A\.B <Cmd>let g:z = 3<CR>
emenu Foo.Nope
cmenu <script> 1000 PopUp.Foo :let g:y = 2<CR>
snoremenu <script> Top.&File.&Open<Tab>^O <Cmd>let g:z = 3<CR>
300xmenu Top.&&Amp "agP
echo S(menu_info('Foo', 's'))
echo S(menu_get('Top.A B', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7vnoremenu icon=foo.png PopUp.Foo <Cmd>let g:z = 3<CR>
tunmenu Top.A\.B
xunmenu Top.A\ B
7tlnoremenu icon=foo.png PopUp.Bar.Baz :let g:y = 2<CR>
amenu enable Foo.Bar
anoremenu 5.5.5 Foo.Baz :let g:x = 1<CR>
%emenu n PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Nope'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0cnoremenu icon=foo.png PopUp.Foo "agP
ounmenu Foo.Bar.Nope
execute "normal! gg$v"
1,3emenu PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu <silent> ]Hidden.x ix<Esc>
nunmenu Top
noremenu! icon=foo.png 1000 Z.a <Cmd>let g:z = 3<CR>
amenu <silent> Z.a text <lt>x>
0imenu Foo.Baz "agP
7nmenu icon=foo.png Top.T<Tab>abc ix<Esc>
echo S(menu_get('Top.x'))
echo S(menu_info('Z', 's'))
echo S(menu_get('Top.&File'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
aunmenu Foo
imenu disable Top.&File.&Open<Tab>^O
menu Z.a gg
emenu Foo.Nope
smenu Z.b.c <C-W>w
7smenu <silent> Foo.Bar.Qux gg
execute "normal! wvl"
2emenu n PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('nmenu Foo.Bar')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu Z.a ix<Esc>
300xnoremenu <silent> Top.&File.&Open<Tab>^O :let g:y = 2<CR>
onoremenu PopUp.Bar.Baz <C-W>w
echo S(menu_get('Top'))
echo S(menu_info('Foo', 't'))
echo S(menu_get('Foo', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7menu! Top.A\.B text <lt>x>
7anoremenu <silent> <script> Top.&&Amp gg
vmenu <silent> <script> 20.Z.b.c :let g:y = 2<CR>
vnoremenu 10.20 Top.T<Tab>abc "agP
xmenu 0 Foo.Ba&r <C-W>w
nmenu Foo.Bar ihello<Esc>
echo execute('tmenu Top.&File')
execute "normal! \<C-V>jl"
1,2emenu s Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0cnoremenu <special> Top.-sep- <C-W>w
300inoremenu 0 Foo.Bar.Qux ihello<Esc>
xunmenu Top.&&Amp
echo S(menu_info('Foo', 's'))
execute "normal! V"
1,3emenu n Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! j"
2emenu o Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu <silent> 5.5.5 Top.&File.&Save <Nop>
vmenu disable Top.&File.&Open<Tab>^O
300cnoremenu 0 Top.x.y <Cmd>let g:z = 3<CR>
inoremenu <silent> Top.T<Tab>abc ihello<Esc>
300imenu <script> Foo.-1- "agP
emenu o Top.&File.&Open<Tab>^O
execute "normal! wvl"
1,3emenu c PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate &File &Fichier
menutranslate
smenu <script> 20.Foo "agP
menu 20 Top.&File.&Save
echo S(menu_get('Foo', 'v'))
echo S(menu_info('Nope', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate Top.x y
tunmenu Foo.Nope
unmenu Foo.Bar
execute "normal! wvl"
emenu o Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 PopUp.Foo
tmenu <silent> <script> 1000 ]Hidden.x a tip
300xmenu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Top.x.y :let g:y = 2<CR>
onoremenu Foo.-1- :let g:y = 2<CR>
echo S(menu_info('Foo.Bar.Qux', 'n'))
emenu i PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu icon=foo.png 20.Top.&File.&Open<Tab>^O text <lt>x>
7vnoremenu Foo <C-W>w
emenu Foo
unmenu! Top.x.y
imenu enable Top.&File.&Save
execute "normal! \<C-V>jl"
1,2emenu n Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('amenu Foo.Bar')
execute "normal! V"
2emenu Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu x Foo.Bar.Qux
7snoremenu Top.&File.&Open<Tab>^O <Nop>
unmenu Top.&&Amp
xmenu <silent> <script> 10.20 Foo.Bar gg
300tlmenu Top.T<Tab>abc <Nop>
echo execute('menu Top.x')
execute "normal! \<C-V>jl"
emenu Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu 20 ]Hidden.x
tlmenu 10.20 Top.-sep- <Nop>
vmenu disable Foo.Bar
noremenu! 20.Top.&File.&Open<Tab>^O gg
aunmenu Top.&File.&Open<Tab>^O
0onoremenu Top.A\ B :let g:x = 1<CR>
execute "normal! $"
1,2emenu o PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate &File &Fichier
echo S(menu_get('Nope'))
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7smenu Z.a ihello<Esc>
noremenu! icon=foo.png 5.5.5 Foo.-1- :let g:x = 1<CR>
300menu icon=foo.png Foo.Baz <C-W>w
nnoremenu icon=foo.png 10.20 Foo.Baz :let g:y = 2<CR>
0noremenu! <silent> <script> 0 Z.a text <lt>x>
emenu i Foo.Nope
echo S(menu_info('Foo', 'a'))
echo S(menu_get('Foo.Bar'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu i Top.A\ B
menu 10.20 Foo <Cmd>let g:z = 3<CR>
300tmenu 3.4.5.6.7.8.9.1.2.3.4 Z.a tip two
tmenu icon=foo.png PopUp.Foo a tip
menu! <silent> Top.A\.B <C-W>w
7onoremenu <silent> <script> PopUp.Bar.Baz <Nop>
echo S(menu_get('Foo.Bar.Qux'))
echo execute('tlmenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7menu <silent> <script> 0 Top.A\ B <Nop>
xunmenu PopUp.Bar.Baz
nmenu enable PopUp.Foo
echo S(menu_info('Nope', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300noremenu! PopUp.Bar.Baz gg
tmenu 5.5.5 Foo.Ba&r a tip
300noremenu! <silent> <script> Foo.Baz text <lt>x>
execute "normal! wvl"
1,2emenu s Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo.Bar', 't'))
echo S(menu_info('Nope', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7noremenu! ]Hidden.x :let g:y = 2<CR>
cnoremenu <silent> <script> 0 Top.&File.&Save ix<Esc>
cnoremenu 10 Foo.Baz gg
echo execute('vmenu Nope')
execute "normal! V"
2emenu Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top.A B', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu <silent> Foo.Bar.Qux :let g:y = 2<CR>
xmenu <silent> <script> Top.&&Amp ihello<Esc>
echo S(menu_info('PopUp', 'n'))
echo S(menu_get('Foo.Bar', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300xnoremenu icon=foo.png 0 Foo.Bar.Qux <Nop>
300cmenu <special> Z.a "agP
echo S(menu_info('Z', 'x'))
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7onoremenu <silent> Top.A\ B ix<Esc>
7nnoremenu 1000 Top.-sep- <C-W>w
amenu 10.20 Z.a <Nop>
echo S(menu_info('PopUp', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7nmenu Top.-sep- gg
xunmenu PopUp.Foo
onoremenu <silent> 10.20 Foo text <lt>x>
emenu x Foo.Nope
execute "normal! \<C-V>jl"
%emenu Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu 20 PopUp.Bar.Baz
nmenu 20 Nope
nmenu <script> 5.5.5 ]Hidden.x <C-W>w
tmenu Foo.Baz tip two
menutranslate
echo S(menu_info('Foo', 'tl'))
echo execute('nmenu Foo')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0noremenu! <silent> Foo.Bar.Qux text <lt>x>
tmenu Nope
7cnoremenu 20.Foo.Baz ix<Esc>
cmenu <silent> <script> 5.5.5 Foo.-1- ix<Esc>
execute "normal! $"
1,3emenu v Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu icon=foo.png 10 Top.A\ B gg
300amenu <special> Foo.Baz gg
xmenu icon=foo.png Foo.Bar text <lt>x>
tunmenu Nope
300nmenu <special> 3.4.5.6.7.8.9.1.2.3.4 Foo.-1- ix<Esc>
echo S(menu_get('Top.&File', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu icon=foo.png 20.Foo.Bar <Cmd>let g:z = 3<CR>
cunmenu Top.A\ B
300cnoremenu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Foo ihello<Esc>
execute "normal! j"
1,3emenu v Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! \<C-V>jl"
emenu i PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu <silent> <script> 10.20 PopUp.Foo gg
7menu Top.A\ B <Cmd>let g:z = 3<CR>
anoremenu 0 Foo.Bar.Qux :let g:y = 2<CR>
menu disable Foo.Bar.Qux
300noremenu! <special> 3.4.5.6.7.8.9.1.2.3.4 Z.b.c :let g:y = 2<CR>
menu 10.20 Foo.Bar.Qux ihello<Esc>
execute "normal! $"
emenu i Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu <special> 10.20 Top.&&Amp :let g:y = 2<CR>
menu! <script> Top.&File.&Open<Tab>^O ix<Esc>
snoremenu icon=foo.png 10 ]Hidden.x text <lt>x>
vunmenu Top.&File.&Save
echo S(menu_get('Foo', '!'))
2emenu Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu enable *
echo S(menu_info('Top', 's'))
echo execute('tlmenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlnoremenu <script> Top.-sep- text <lt>x>
cnoremenu <special> 10 Z.a <C-W>w
tlnoremenu <special> 1000 Top.A\.B <C-W>w
emenu c Top.&&Amp
echo S(menu_get('Top.x'))
echo S(menu_info('PopUp', '!'))
echo S(menu_info('Top.x', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu Top.T<Tab>abc <Nop>
noremenu <silent> <script> 10.20 Foo.-1- text <lt>x>
inoremenu <silent> <script> Top.x.y text <lt>x>
echo execute('cmenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu <silent> <script> 10 Top.A\ B ix<Esc>
nnoremenu 0 Foo.Ba&r ihello<Esc>
cmenu Top.x.y :let g:x = 1<CR>
snoremenu <silent> <script> 1000 Top.-sep- <Cmd>let g:z = 3<CR>
echo S(menu_info('Nope', 'v'))
echo S(menu_get('Foo.Bar'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu disable Foo.Baz
echo execute('nmenu Foo')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu icon=foo.png Top.&File.&Open<Tab>^O <Cmd>let g:z = 3<CR>
300omenu Top.A\ B :let g:y = 2<CR>
execute "normal! $"
2emenu v Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
aunmenu Top.A\ B
7menu! Top.-sep- <C-W>w
nmenu enable Top.x.y
echo execute('imenu PopUp')
echo S(menu_get('PopUp', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! PopUp.Foo <C-W>w
echo S(menu_get('Top.A B', 'o'))
echo S(menu_get('Foo.Bar'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
onoremenu Top.&&Amp <Nop>
nunmenu Foo.Nope
nmenu <special> Z.b.c <Nop>
300tlnoremenu Z.a :let g:x = 1<CR>
echo S(menu_get('PopUp', 'c'))
emenu v Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nunmenu Z.a
tlnoremenu 3.4.5.6.7.8.9.1.2.3.4 Foo :let g:x = 1<CR>
sunmenu Top.&File.&Save
0imenu <silent> ]Hidden.x <Nop>
emenu Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! \<C-V>jl"
emenu i Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Nope', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu 0 PopUp.Bar.Baz ihello<Esc>
echo execute('menu! Z')
execute "normal! gg$v"
2emenu c Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! gg$v"
emenu i PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
sunmenu Foo.Bar.Qux
7menu icon=foo.png 1000 Top.A\ B :let g:y = 2<CR>
tlmenu <silent> 5.5.5 Top.x.y <Cmd>let g:z = 3<CR>
7snoremenu <script> PopUp.Foo :let g:x = 1<CR>
echo execute('tmenu PopUp')
echo S(menu_get('Z', 'c'))
echo S(menu_get('Top.x', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0tlmenu icon=foo.png 10.20 Z.a :let g:x = 1<CR>
echo S(menu_info('Z', '!'))
execute "normal! V"
emenu o Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu <special> Foo ix<Esc>
7nnoremenu 3.4.5.6.7.8.9.1.2.3.4 Foo.-1- <Nop>
7menu ]Hidden.x ix<Esc>
aunmenu 
emenu t Top.A\.B
emenu c Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Foo', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu icon=foo.png Foo.Bar "agP
echo S(menu_get('Top.x', 'v'))
echo S(menu_info('Foo', 'tl'))
echo execute('nmenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu v Foo.Nope
amenu icon=foo.png 10 Foo.Ba&r <Cmd>let g:z = 3<CR>
echo S(menu_info('Z', 'i'))
echo S(menu_info('Foo.Bar', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlmenu <script> 10.20 Foo.Bar.Qux :let g:x = 1<CR>
anoremenu <special> Z.a "agP
vunmenu Foo.Ba&r
anoremenu 10.20 Foo.Ba&r <Cmd>let g:z = 3<CR>
emenu t Top.T<Tab>abc
300noremenu! <script> Z.b.c :let g:x = 1<CR>
echo S(menu_info('Top.x', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300xmenu <script> 3.4.5.6.7.8.9.1.2.3.4 Top.x.y ix<Esc>
amenu disable Foo.Bar.Nope
echo S(menu_info('Z', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu disable ]Hidden.x
noremenu 20.Z.a ix<Esc>
emenu .x
300onoremenu <silent> 10.20 Foo.Bar.Qux "agP
tmenu <silent> 0 PopUp.Bar.Baz a tip
echo S(menu_get(''))
echo S(menu_get('Foo', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu PopUp.Bar.Baz
nmenu enable ]Hidden.x
300noremenu! <silent> PopUp.Bar.Baz ihello<Esc>
menu 10 PopUp.Foo ihello<Esc>
execute "normal! wvl"
emenu n Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Nope', '!'))
execute "normal! gg$v"
emenu v Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu PopUp.Bar.Baz "agP
vmenu enable Foo.Baz
7inoremenu icon=foo.png Top.&File.&Open<Tab>^O <C-W>w
7menu! Top.&&Amp <Nop>
unmenu Nope
echo S(menu_info('Nope', 'n'))
echo S(menu_info('Foo', 'tl'))
echo S(menu_get('Z', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! <silent> <script> 20.Top.-sep- ix<Esc>
ounmenu Top
tmenu 5.5.5 Top.A\.B a tip
echo S(menu_get('PopUp', 'a'))
echo S(menu_info('Top.&File', 'v'))
echo S(menu_get('Top.A B', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu <silent> <script> Top.&File.&Save tip two
0xnoremenu <silent> 10 Top.A\ B "agP
menu! disable Nope
300vmenu icon=foo.png 1000 Foo.Baz <C-W>w
echo S(menu_get('PopUp', 'c'))
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! 10 Foo.Baz :let g:x = 1<CR>
imenu enable PopUp.Bar.Baz
xunmenu Top.&File.&Open<Tab>^O
echo S(menu_info('Top.&File', 's'))
echo S(menu_info('Z', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlmenu <special> 10.20 Foo.Ba&r <Nop>
0tmenu <silent> Top.&File.&Open<Tab>^O tip two
amenu icon=foo.png Z.b.c <Nop>
amenu Foo.-1-
0imenu Foo.Bar :let g:x = 1<CR>
7tlnoremenu icon=foo.png PopUp.Foo <C-W>w
echo S(menu_get('Nope', ''))
echo S(menu_get('Nope'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
aunmenu Top.&File.&Save
menu enable *
300smenu <special> 3.4.5.6.7.8.9.1.2.3.4 Foo ix<Esc>
nunmenu *
amenu Z.b.c
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu <special> Foo.Baz :let g:y = 2<CR>
execute "normal! gg$v"
1,2emenu n Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Foo.Bar.Qux', ''))
echo S(menu_get('Foo.Bar.Qux', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0menu! <script> 20.Z.a ihello<Esc>
emenu o Top.&File.&Open<Tab>^O
300menu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Foo.-1- <C-W>w
300vnoremenu 3.4.5.6.7.8.9.1.2.3.4 Foo text <lt>x>
echo S(menu_info('PopUp', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cnoremenu <silent> <script> Top.&&Amp <Nop>
unmenu! PopUp.Bar.Baz
echo S(menu_info('Foo', 'o'))
echo S(menu_get('Z', 'n'))
echo S(menu_info('PopUp', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
onoremenu 20.PopUp.Bar.Baz text <lt>x>
menutranslate Foo Fu
tunmenu PopUp.Foo
echo execute('omenu Top')
echo S(menu_info('PopUp', 'a'))
echo S(menu_get('Top', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu 20 Foo.Bar.Nope
noremenu 10.20 Top.-sep- text <lt>x>
vunmenu PopUp.Bar.Baz
echo S(menu_get('Nope', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu <silent> 0 Foo.Bar.Qux :let g:y = 2<CR>
menu! icon=foo.png Top.x.y ihello<Esc>
onoremenu 20.Top.&&Amp ihello<Esc>
300tlnoremenu Top.x.y ix<Esc>
amenu 20 Z.b.c
echo execute('xmenu ')
echo execute('omenu Foo.Bar.Qux')
echo S(menu_get('Foo', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu 5.5.5 Top.&File.&Open<Tab>^O "agP
300nmenu <script> Foo :let g:x = 1<CR>
echo execute('cmenu Foo')
echo execute('vmenu Nope')
echo S(menu_get('Foo', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu 20.Top.&File.&Save ihello<Esc>
xmenu 5.5.5 PopUp.Foo :let g:y = 2<CR>
execute "normal! wvl"
1,3emenu c Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu enable Foo.Ba&r
menu 10.20 PopUp.Foo text <lt>x>
menu! Top.A\.B text <lt>x>
amenu Z.a
7inoremenu <script> Top.A\.B "agP
300menu icon=foo.png 20.Top.x.y <Nop>
execute "normal! $"
emenu n Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! wvl"
emenu v Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('PopUp', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7nnoremenu <silent> 20.Top.A\.B <C-W>w
0omenu 10.20 Z.b.c "agP
inoremenu <silent> <script> 10 Top.T<Tab>abc gg
tmenu Top.x.y tip two
menutranslate &File &Fichier
vnoremenu <silent> <script> 0 Foo text <lt>x>
echo execute('tlmenu Foo')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7cmenu 5.5.5 Foo.Bar :let g:y = 2<CR>
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0amenu Top.A\ B <C-W>w
unmenu ]Hidden.x
echo execute('vmenu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0amenu <special> 3.4.5.6.7.8.9.1.2.3.4 Z.b.c text <lt>x>
aunmenu Top.x.y
300amenu Top.x.y <Nop>
300noremenu <script> Foo.Ba&r <Nop>
nnoremenu icon=foo.png Top.x.y <C-W>w
300omenu <silent> 20.Top.&File.&Open<Tab>^O <Nop>
echo S(menu_get('Top.A B'))
2emenu v Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Foo.Bar.Qux', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu enable Foo.Baz
emenu *
echo S(menu_info('PopUp', 'v'))
echo S(menu_info('Foo', 'a'))
execute "normal! j"
1,2emenu Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu <silent> 0 Foo.-1- gg
noremenu Nope
nmenu <silent> 20.Foo.Ba&r ihello<Esc>
7noremenu! <silent> Top.T<Tab>abc <Cmd>let g:z = 3<CR>
300menu! 10 Top.T<Tab>abc ix<Esc>
emenu Top.T<Tab>abc
echo S(menu_get('', 'tl'))
echo S(menu_info('Foo', 't'))
echo S(menu_info('Top.&File', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300cmenu <silent> <script> 5.5.5 Top.&File.&Save <Cmd>let g:z = 3<CR>
iunmenu 
0xmenu <special> Top.T<Tab>abc "agP
echo S(menu_info('Top.A B', '!'))
emenu n Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300omenu <special> Top.A\ B <C-W>w
xnoremenu 10.20 Top.-sep- "agP
echo S(menu_get('Top.&File', 'i'))
execute "normal! $"
emenu Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! wvl"
%emenu Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu v Top.&File.&Save
vmenu <silent> Top.-sep- text <lt>x>
nunmenu .x
vmenu <special> Top.x.y ix<Esc>
7menu 5.5.5 Foo.Bar.Qux <Cmd>let g:z = 3<CR>
7smenu <silent> Foo.Bar.Qux :let g:y = 2<CR>
echo S(menu_info('Foo.Bar', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300noremenu! icon=foo.png PopUp.Bar.Baz :let g:x = 1<CR>
tunmenu 
menu! icon=foo.png 20.Z.a gg
iunmenu Z.a
nnoremenu <silent> 10.20 Top.T<Tab>abc :let g:y = 2<CR>
menu! <silent> 20.Foo.Bar.Qux <Nop>
echo S(menu_info('PopUp', 'n'))
echo S(menu_get('Top.x', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0nnoremenu Top.&File.&Open<Tab>^O <Cmd>let g:z = 3<CR>
execute "normal! $"
1,3emenu i Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('PopUp', 'tl'))
execute "normal! \<C-V>jl"
emenu Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu x Foo.Baz
300xmenu 5.5.5 Top.&File.&Save text <lt>x>
vnoremenu 20.Foo.-1- "agP
0xnoremenu Foo.Bar.Qux :let g:x = 1<CR>
omenu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Z.b.c <Cmd>let g:z = 3<CR>
menu! <special> 10 Foo.Bar :let g:y = 2<CR>
echo execute('tlmenu Foo.Bar.Qux')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu 20.Foo.-1- ihello<Esc>
echo execute('xmenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu Top.A\.B
7menu! Top.&&Amp gg
xmenu <script> 3.4.5.6.7.8.9.1.2.3.4 Foo.-1- text <lt>x>
echo S(menu_get('', 'a'))
execute "normal! $"
emenu v Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
emenu Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu <silent> <script> 5.5.5 Top.&File.&Open<Tab>^O :let g:y = 2<CR>
7menu <special> 3.4.5.6.7.8.9.1.2.3.4 Top.&File.&Save gg
sunmenu Top.-sep-
0amenu 1000 Top.A\ B <C-W>w
0tlmenu icon=foo.png Foo.Ba&r ix<Esc>
%emenu v Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('cmenu Z')
echo execute('xmenu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu enable Foo.Ba&r
menutranslate Top.x y
menu! enable PopUp.Foo
7smenu <special> Top.&File.&Open<Tab>^O <C-W>w
vmenu disable 
echo S(menu_get('Foo.Bar.Qux', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cnoremenu <silent> <script> 1000 Foo <C-W>w
echo S(menu_info('Top.A B', 'a'))
echo S(menu_get('Top', 'c'))
echo S(menu_info('Top', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu i Top.&&Amp
menu! Foo.Bar.Qux
300onoremenu PopUp.Bar.Baz gg
7omenu icon=foo.png PopUp.Bar.Baz :let g:x = 1<CR>
echo S(menu_get('Foo.Bar', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu <script> PopUp.Foo :let g:y = 2<CR>
7xnoremenu <special> Top.-sep- :let g:y = 2<CR>
inoremenu 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar.Qux gg
echo S(menu_get('Foo.Bar'))
echo S(menu_get('PopUp'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu t Top.x.y
0menu! Foo.Bar :let g:y = 2<CR>
echo S(menu_get('Foo', 'n'))
echo S(menu_get('Z', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
onoremenu 5.5.5 Top.A\.B "agP
unmenu Nope
echo S(menu_get('Nope', 's'))
execute "normal! gg$v"
1,2emenu i Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! V"
emenu i Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 ]Hidden.x
tlnoremenu <silent> <script> 5.5.5 Foo.Bar :let g:y = 2<CR>
aunmenu Nope
menu <silent> <script> Top.T<Tab>abc <Cmd>let g:z = 3<CR>
amenu 20 PopUp.Foo
echo S(menu_info('Foo.Bar', '!'))
echo S(menu_get('Top.&File', 'x'))
echo execute('xmenu Foo.Bar')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu disable Nope
echo S(menu_get(''))
echo S(menu_info('Top', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu disable Z.a
emenu s Foo.Baz
echo S(menu_info('Nope', 'o'))
echo S(menu_get('Top.x', 'tl'))
echo S(menu_get('Z', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0vnoremenu PopUp.Foo gg
cnoremenu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Foo.-1- "agP
tlnoremenu icon=foo.png Foo.-1- "agP
echo S(menu_info('Top.&File', 'a'))
echo S(menu_get('PopUp'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu <special> 10.20 Foo.Ba&r :let g:x = 1<CR>
tunmenu Top.-sep-
xunmenu Foo.Baz
emenu v Top.&File.&Open<Tab>^O
smenu <silent> <script> 5.5.5 Z.b.c ihello<Esc>
execute "normal! V"
1,2emenu i Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tunmenu Foo
omenu icon=foo.png 0 PopUp.Bar.Baz ihello<Esc>
300inoremenu <script> Foo.-1- :let g:y = 2<CR>
nunmenu Top.x.y
7noremenu <silent> Foo.-1- ix<Esc>
0inoremenu 3.4.5.6.7.8.9.1.2.3.4 Foo <Cmd>let g:z = 3<CR>
echo S(menu_info('Foo', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu 1000 Z.a <Nop>
menu Foo.Bar ix<Esc>
emenu c Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu c *
amenu <silent> 5.5.5 Top.-sep- gg
imenu disable Top.T<Tab>abc
echo S(menu_get('Foo.Bar'))
echo S(menu_get('Z', 'i'))
echo S(menu_get('Top.A B', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu s ]Hidden.x
7amenu 5.5.5 Foo.Bar <Cmd>let g:z = 3<CR>
echo S(menu_get('PopUp', 'i'))
echo execute('tmenu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0cnoremenu <special> Z.a <C-W>w
echo S(menu_get('PopUp', 's'))
echo S(menu_get('PopUp', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate x
nmenu 20 Foo.-1-
emenu Foo.Ba&r
nunmenu Z.b.c
echo S(menu_info('Top', 'c'))
echo S(menu_info('', 'tl'))
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu Top.T<Tab>abc
menutranslate Bar B\ ar
300anoremenu Foo.-1- :let g:y = 2<CR>
300cnoremenu <silent> 10.20 PopUp.Bar.Baz "agP
emenu n Foo.Ba&r
menu 20.Top.A\ B :let g:x = 1<CR>
echo execute('omenu Z')
echo execute('omenu Top')
execute "normal! $"
emenu n Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu disable Z.a
300menu! 0 Foo text <lt>x>
execute "normal! $"
1,3emenu c Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu enable Foo.Bar
cnoremenu 1000 Z.b.c text <lt>x>
echo execute('omenu Foo.Bar.Qux')
execute "normal! j"
1,2emenu n Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nunmenu Top.A\.B
xmenu 5.5.5 Top.T<Tab>abc <Cmd>let g:z = 3<CR>
noremenu 5.5.5 Top.x.y "agP
cnoremenu PopUp.Foo <Nop>
echo S(menu_get('Top.A B'))
echo S(menu_info('Foo', 'n'))
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 Foo
echo S(menu_get('Top.A B', 'o'))
echo S(menu_get('PopUp'))
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu <silent> 5.5.5 Z.a <Nop>
7xmenu icon=foo.png Top.-sep- ihello<Esc>
300snoremenu <script> PopUp.Foo :let g:y = 2<CR>
execute "normal! \<C-V>jl"
emenu s Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('tlmenu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300imenu icon=foo.png 1000 Top.A\.B text <lt>x>
7tmenu <silent> <script> Foo.Baz a tip
emenu n Foo.Baz
xnoremenu 1000 PopUp.Foo <C-W>w
echo S(menu_info('Nope', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu 20.]Hidden.x <C-W>w
emenu i Top.A\ B
omenu 20.Top.-sep- <Nop>
cnoremenu 5.5.5 Foo.-1- <Nop>
menu <silent> <script> Top.T<Tab>abc ix<Esc>
menu! <silent> <script> 10.20 Foo.Baz text <lt>x>
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
ounmenu Z.b.c
vmenu PopUp.Foo <C-W>w
imenu enable Z.b.c
tlmenu <silent> 10.20 Z.b.c :let g:x = 1<CR>
echo execute('imenu Foo.Bar')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! disable Foo.Bar.Qux
smenu 10.20 Top.x.y text <lt>x>
echo S(menu_info('Top.x', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu <script> 20.Foo.Bar.Qux "agP
menu disable Nope
iunmenu Nope
echo execute('nmenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu <silent> 1000 Top.&&Amp gg
7vnoremenu <silent> <script> 5.5.5 Foo.Bar text <lt>x>
xnoremenu <script> Top.&File.&Open<Tab>^O :let g:x = 1<CR>
echo execute('nmenu Top.x')
echo S(menu_get('Top.x'))
echo S(menu_info('Foo.Bar.Qux', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu <script> 3.4.5.6.7.8.9.1.2.3.4 Top.-sep- <C-W>w
amenu enable Foo.Bar
ounmenu Foo
0menu Foo.Baz gg
300nmenu icon=foo.png Foo.Bar.Qux <Nop>
echo S(menu_get('Foo.Bar', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! <silent> <script> 20.Top.&&Amp <Nop>
menu! disable Top.&File.&Save
menu disable ]Hidden.x
echo S(menu_get(''))
echo S(menu_info('Foo', 'n'))
echo S(menu_info('Top', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7omenu <silent> 1000 PopUp.Foo <C-W>w
7nmenu <special> 20.Foo <C-W>w
menu! Foo.Bar.Nope
menu disable Z.a
execute "normal! $"
emenu n Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7menu! 5.5.5 Foo.Ba&r :let g:y = 2<CR>
xnoremenu 1000 Foo.Bar ix<Esc>
tlunmenu Top.&File.&Save
execute "normal! V"
1,2emenu c Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! j"
emenu i Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
emenu s Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0vnoremenu Foo.Ba&r ihello<Esc>
onoremenu <script> PopUp.Foo :let g:y = 2<CR>
emenu o Foo.Baz
7amenu Top.-sep- <Cmd>let g:z = 3<CR>
smenu 10.20 Foo.Bar ix<Esc>
echo S(menu_get('Foo.Bar.Qux', '!'))
echo S(menu_get('Top.x', 'o'))
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu 3.4.5.6.7.8.9.1.2.3.4 Foo.-1- <Nop>
0anoremenu <special> 3.4.5.6.7.8.9.1.2.3.4 PopUp.Bar.Baz <Nop>
echo S(menu_get('Z'))
echo execute('nmenu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! disable Top.&&Amp
tlnoremenu Foo <C-W>w
tmenu <special> Foo.Baz a tip
menu 10 Top.&File.&Open<Tab>^O gg
tmenu <special> 0 Top.&File.&Save tip two
echo execute('vmenu Foo.Bar.Qux')
echo S(menu_get('Top.A B', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7tlnoremenu Top.A\ B ix<Esc>
nmenu enable Foo.Bar
smenu 10 ]Hidden.x <Cmd>let g:z = 3<CR>
aunmenu .x
echo execute('menu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu disable Foo.Bar.Nope
echo S(menu_get('Top.A B', 's'))
echo execute('vmenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu x Top.T<Tab>abc
unmenu! Foo
tlnoremenu 0 Top.&&Amp <Cmd>let g:z = 3<CR>
300nnoremenu PopUp.Foo <C-W>w
cunmenu Nope
0inoremenu <special> Top.T<Tab>abc :let g:x = 1<CR>
emenu s Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Foo.Bar', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0inoremenu Foo <Cmd>let g:z = 3<CR>
unmenu Top.A\ B
300noremenu Top.A\.B <C-W>w
echo execute('smenu Top.A B')
execute "normal! $"
%emenu v Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Z', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
snoremenu <special> 10 PopUp.Foo <Nop>
echo execute('cmenu ')
echo execute('omenu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu Top.T<Tab>abc
menu! 5.5.5 Top.&&Amp text <lt>x>
echo S(menu_info('PopUp', 'i'))
echo execute('omenu Foo.Bar')
execute "normal! j"
2emenu o Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300snoremenu <silent> Z.b.c :let g:x = 1<CR>
menu! enable Z.b.c
echo S(menu_get(''))
echo S(menu_info('Z', 'x'))
echo execute('menu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu enable Top.T<Tab>abc
nnoremenu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Top.x.y gg
execute "normal! gg$v"
1,2emenu Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('smenu PopUp')
echo S(menu_info('Foo', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlnoremenu <silent> 3.4.5.6.7.8.9.1.2.3.4 Top.x.y :let g:x = 1<CR>
echo S(menu_get('Top'))
execute "normal! gg$v"
emenu i Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo.Bar', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu *
execute "normal! gg$v"
%emenu s Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! j"
emenu Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu <special> 0 PopUp.Foo text <lt>x>
tlnoremenu 3.4.5.6.7.8.9.1.2.3.4 Z.b.c ix<Esc>
snoremenu <silent> <script> Top.&File.&Save text <lt>x>
menu! enable Top.&File.&Save
execute "normal! V"
1,3emenu n Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! wvl"
emenu s Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('PopUp', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu Top.&File.&Open<Tab>^O
300cnoremenu <special> Foo.Bar <Nop>
tmenu 
cnoremenu 20.Top.T<Tab>abc <C-W>w
nnoremenu <special> 10.20 Z.b.c ix<Esc>
anoremenu <script> 1000 Top.A\.B <C-W>w
echo S(menu_info('Top', 'v'))
echo S(menu_get('Top.x', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu <silent> <script> 5.5.5 Top.x.y :let g:y = 2<CR>
300menu <silent> 20.Top.A\.B <C-W>w
cmenu <silent> <script> 1000 PopUp.Foo gg
echo S(menu_get('Nope'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu icon=foo.png 1000 Top.&File.&Open<Tab>^O text <lt>x>
inoremenu 20.PopUp.Foo <Cmd>let g:z = 3<CR>
noremenu <special> 20.Foo.Ba&r "agP
nnoremenu <silent> <script> 5.5.5 Top.T<Tab>abc ix<Esc>
menu icon=foo.png 20.Top.-sep- <C-W>w
execute "normal! gg$v"
1,3emenu PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Nope'))
echo S(menu_info('Z', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu enable Foo.Nope
vmenu disable Foo.Nope
tunmenu Top.T<Tab>abc
echo S(menu_get('Nope', 'o'))
echo execute('imenu Top.x')
echo S(menu_info('Top.&File', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7cmenu Z.b.c ihello<Esc>
execute "normal! $"
emenu o Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu Top.&File.&Save
300cmenu <silent> 10 Top.&File.&Open<Tab>^O <Cmd>let g:z = 3<CR>
7noremenu! <silent> 20.Top.A\ B ix<Esc>
menu Foo.-1-
amenu 20 Top
amenu <silent> <script> 10 Z.a <Nop>
echo S(menu_info('Nope', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300menu <special> 1000 Foo.-1- :let g:x = 1<CR>
anoremenu Foo.Bar.Qux :let g:y = 2<CR>
echo S(menu_get('Top.A B'))
echo S(menu_info('Z', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0tlnoremenu <silent> 1000 Top.-sep- <Cmd>let g:z = 3<CR>
smenu <silent> <script> 20.Top.A\ B text <lt>x>
echo S(menu_info('', 'v'))
echo S(menu_get('Z', ''))
echo S(menu_get('Foo.Bar', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu 3.4.5.6.7.8.9.1.2.3.4 PopUp.Foo :let g:y = 2<CR>
menu disable Foo.Ba&r
imenu disable Foo.Bar.Qux
0menu ]Hidden.x ix<Esc>
smenu <special> 20.Top.&&Amp ix<Esc>
emenu i Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.x'))
echo execute('amenu Foo.Bar')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300noremenu! <script> Top.A\.B text <lt>x>
0anoremenu icon=foo.png 1000 Foo.Ba&r "agP
vmenu Foo.Baz
amenu disable Top.T<Tab>abc
menu! enable Foo.Ba&r
echo S(menu_get('Foo.Bar.Qux', ''))
execute "normal! j"
1,2emenu o Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300cnoremenu <special> 5.5.5 Foo.Bar.Qux <Cmd>let g:z = 3<CR>
7cnoremenu <script> 1000 Top.&&Amp ihello<Esc>
vmenu Foo.Bar.Qux
vmenu disable Foo.Ba&r
7menu <silent> 3.4.5.6.7.8.9.1.2.3.4 Z.b.c gg
onoremenu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Top.&File.&Open<Tab>^O ix<Esc>
echo S(menu_get('Nope'))
execute "normal! j"
2emenu o Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
ounmenu .x
cnoremenu <silent> <script> 10.20 Top.x.y "agP
emenu Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('xmenu Foo')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu <script> 5.5.5 Z.b.c :let g:x = 1<CR>
300cmenu <script> 0 Top.T<Tab>abc gg
menu <silent> <script> 0 PopUp.Bar.Baz ihello<Esc>
cnoremenu <silent> Foo.-1- <Cmd>let g:z = 3<CR>
cnoremenu icon=foo.png 5.5.5 Top.A\.B gg
echo S(menu_get('Top.A B'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7vmenu Top.T<Tab>abc gg
emenu t Top.A\.B
xnoremenu 10.20 PopUp.Foo <Cmd>let g:z = 3<CR>
execute "normal! wvl"
emenu o Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7menu <special> Foo text <lt>x>
7amenu icon=foo.png Top.T<Tab>abc :let g:x = 1<CR>
menutranslate &File &Fichier
echo S(menu_get('Nope', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu <silent> 20.PopUp.Foo <C-W>w
execute "normal! $"
2emenu v PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('menu! Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! disable PopUp.Foo
amenu Top
echo execute('omenu Foo')
execute "normal! $"
emenu n Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7noremenu <special> 0 Foo gg
7xnoremenu Top.-sep- text <lt>x>
vmenu <special> Foo.Baz :let g:x = 1<CR>
echo S(menu_info('Foo', 'v'))
echo S(menu_get('Foo.Bar.Qux'))
execute "normal! \<C-V>jl"
emenu i PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu enable Top
menu Foo.-1-
aunmenu PopUp.Foo
echo S(menu_get('Top', '!'))
emenu n Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! <silent> Foo.Ba&r ix<Esc>
7menu! Top.&&Amp ihello<Esc>
300amenu Top.A\.B <C-W>w
7noremenu! <silent> <script> Z.a <Nop>
emenu i .x
echo S(menu_get('Top.A B'))
echo execute('amenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu <script> Z.a gg
vmenu 10 Foo.Bar :let g:y = 2<CR>
300nmenu Foo.Bar text <lt>x>
7menu! <script> PopUp.Foo "agP
300snoremenu <silent> <script> Top.A\.B ihello<Esc>
0vnoremenu <script> Foo.-1- :let g:x = 1<CR>
echo execute('imenu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
iunmenu Top.x.y
vunmenu Foo.Bar
tlmenu 10 Top.&File.&Save :let g:x = 1<CR>
300cnoremenu Top.&File.&Save gg
nmenu Top.x.y
execute "normal! wvl"
1,2emenu i Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu t ]Hidden.x
0menu! <script> Z.b.c gg
tlnoremenu <silent> 10.20 Foo.Baz :let g:y = 2<CR>
7tmenu icon=foo.png Z.a tip two
execute "normal! $"
emenu n Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top', 'n'))
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0anoremenu icon=foo.png Foo.Ba&r <Nop>
menu! disable Foo.-1-
7omenu <special> Top.x.y "agP
0smenu 5.5.5 Top.-sep- <C-W>w
vmenu enable Foo.Bar.Nope
echo execute('tlmenu Foo')
echo execute('omenu Top')
echo execute('cmenu Top.x')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate
7tmenu icon=foo.png 0 Top.T<Tab>abc tip two
0cnoremenu Top.x.y <Cmd>let g:z = 3<CR>
menu! enable Foo.-1-
amenu 20 Foo.-1-
0nmenu Foo.Bar "agP
execute "normal! j"
2emenu o Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top'))
echo S(menu_info('Nope', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu PopUp.Foo
smenu <silent> 0 Z.a :let g:y = 2<CR>
echo S(menu_get('Z', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu <silent> 10.20 Foo.Bar.Qux ix<Esc>
xnoremenu <special> 1000 Foo.-1- <Cmd>let g:z = 3<CR>
imenu disable PopUp.Foo
xnoremenu <silent> 0 Z.b.c <C-W>w
anoremenu <silent> <script> 20.Top.A\.B ix<Esc>
echo S(menu_info('Foo', 'tl'))
echo S(menu_info('Z', 's'))
execute "normal! \<C-V>jl"
emenu s Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu disable Top
vnoremenu 0 Foo ihello<Esc>
7tmenu icon=foo.png Z.a a tip
amenu enable Top.-sep-
emenu s ]Hidden.x
%emenu c Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top.&File', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7snoremenu <script> 5.5.5 PopUp.Bar.Baz <Cmd>let g:z = 3<CR>
execute "normal! $"
1,2emenu n PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0xmenu <silent> Top.&File.&Open<Tab>^O <Cmd>let g:z = 3<CR>
echo S(menu_info('Foo', 'a'))
echo execute('imenu Top.A B')
echo execute('imenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! icon=foo.png PopUp.Foo ihello<Esc>
300smenu ]Hidden.x :let g:x = 1<CR>
menutranslate Top.x y
echo S(menu_get('Top.A B'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cunmenu Foo.Bar.Qux
echo S(menu_info('Top.x', ''))
execute "normal! $"
emenu o PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
sunmenu Top.x.y
0xnoremenu Foo.Baz <C-W>w
echo S(menu_get('Top.x'))
echo execute('vmenu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0vmenu <script> 3.4.5.6.7.8.9.1.2.3.4 Top.x.y <Cmd>let g:z = 3<CR>
tunmenu Top.-sep-
echo S(menu_get('Foo', 's'))
echo execute('xmenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300tlmenu Top.T<Tab>abc :let g:y = 2<CR>
nmenu disable Z.b.c
iunmenu Foo.Nope
onoremenu icon=foo.png Top.x.y <Cmd>let g:z = 3<CR>
snoremenu <silent> Foo.Baz <Nop>
echo S(menu_info('Top.x', ''))
echo S(menu_info('Top', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7vmenu 3.4.5.6.7.8.9.1.2.3.4 Top.&File.&Save "agP
0menu! Foo.Ba&r :let g:x = 1<CR>
noremenu <script> 3.4.5.6.7.8.9.1.2.3.4 Top.T<Tab>abc <Nop>
nnoremenu <special> 1000 Top.A\ B :let g:y = 2<CR>
echo S(menu_get('Top.&File', 'n'))
execute "normal! wvl"
1,3emenu s Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! j"
emenu c Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0snoremenu <special> Foo.Ba&r <Cmd>let g:z = 3<CR>
300cmenu <silent> Top.-sep- gg
echo execute('cmenu Foo.Bar')
echo S(menu_get('Top.&File', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlmenu Foo.Bar.Qux <C-W>w
0smenu icon=foo.png Foo.Ba&r :let g:y = 2<CR>
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu 20.Top.x.y ix<Esc>
noremenu! icon=foo.png 10.20 Top.&File.&Open<Tab>^O text <lt>x>
7inoremenu icon=foo.png 5.5.5 Top.A\.B <Nop>
menu! enable .x
menu <silent> 0 Foo.-1- gg
smenu 1000 Top.&&Amp :let g:y = 2<CR>
execute "normal! gg$v"
emenu s Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Foo', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7snoremenu <script> Foo.Bar.Qux ix<Esc>
7cnoremenu <special> Foo.-1- :let g:y = 2<CR>
echo S(menu_info('Foo.Bar', 's'))
echo execute('menu Foo')
echo execute('cmenu Z')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
aunmenu Top.-sep-
1,3emenu c Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
ounmenu Z.a
echo S(menu_get('PopUp', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu <special> 20.Top.&File.&Open<Tab>^O <Cmd>let g:z = 3<CR>
imenu <silent> Top.A\.B <C-W>w
emenu o Z.b.c
execute "normal! \<C-V>jl"
%emenu i Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu Top.&File.&Save
300menu 10.20 Foo.Bar.Qux :let g:x = 1<CR>
menu 1000 Top.-sep- text <lt>x>
sunmenu PopUp.Bar.Baz
300imenu <script> 0 Foo.Bar.Qux :let g:y = 2<CR>
7imenu ]Hidden.x gg
1,2emenu i Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! j"
2emenu PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu 20 Top.T<Tab>abc
tlunmenu Foo.-1-
cmenu 20.Top.x.y gg
snoremenu <silent> Z.b.c <Nop>
tlmenu <script> 5.5.5 Foo.Bar :let g:x = 1<CR>
omenu <silent> <script> 10 PopUp.Foo gg
echo S(menu_get('Foo.Bar.Qux', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlmenu <silent> Foo.Ba&r text <lt>x>
execute "normal! wvl"
1,3emenu o Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('menu ')
execute "normal! j"
emenu i Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
sunmenu Top.A\.B
300xnoremenu 0 ]Hidden.x ix<Esc>
echo execute('vmenu Nope')
echo S(menu_get('Top'))
echo S(menu_get('Top.A B'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 PopUp.Foo
echo S(menu_get('', 'a'))
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu Nope
300onoremenu <special> Z.a :let g:x = 1<CR>
300imenu ]Hidden.x <Nop>
vmenu enable .x
noremenu 5.5.5 PopUp.Foo ix<Esc>
unmenu! Foo
echo S(menu_info('Top.&File', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xunmenu Top.&File.&Save
echo S(menu_get('Foo.Bar.Qux', 'x'))
echo S(menu_get('Foo', 'v'))
echo S(menu_get('Top.A B'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
sunmenu Top.T<Tab>abc
tunmenu Top
0nmenu Foo.Baz <Nop>
amenu 20 
noremenu! 10 ]Hidden.x "agP
7nnoremenu <script> Top.A\.B <Cmd>let g:z = 3<CR>
execute "normal! wvl"
emenu Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top', 'x'))
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu <silent> <script> 5.5.5 Foo.Baz :let g:y = 2<CR>
menu enable PopUp.Foo
tlnoremenu <silent> Z.b.c :let g:x = 1<CR>
nmenu icon=foo.png 20.Top.A\.B "agP
noremenu Top.&File.&Save
vmenu disable ]Hidden.x
echo S(menu_get('Top.&File'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu enable Z.b.c
imenu enable Top.&File.&Open<Tab>^O
nmenu 20 Nope
echo S(menu_info('Top.&File', 'tl'))
echo S(menu_get('Nope', 'n'))
echo S(menu_info('Foo', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate Bar B\ ar
imenu enable Z.b.c
nmenu <silent> <script> 10 Top.A\ B <Cmd>let g:z = 3<CR>
tmenu Foo a tip
omenu <silent> <script> Foo.Ba&r text <lt>x>
emenu Top.T<Tab>abc
execute "normal! $"
emenu v Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu Foo "agP
amenu enable Z.a
tmenu <script> 10 Top.A\.B a tip
echo execute('amenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu <special> Top.T<Tab>abc ix<Esc>
emenu n ]Hidden.x
unmenu! 
amenu enable Foo.Bar.Qux
imenu disable Top.T<Tab>abc
echo S(menu_info('Z', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
onoremenu <silent> Top.T<Tab>abc <Cmd>let g:z = 3<CR>
echo execute('tmenu ')
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu enable Nope
tmenu Foo.Nope
nnoremenu <script> 5.5.5 Z.a :let g:x = 1<CR>
emenu s Foo.Baz
execute "normal! $"
emenu n Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0nnoremenu <silent> <script> Z.b.c <C-W>w
inoremenu icon=foo.png 0 Foo <C-W>w
noremenu PopUp.Bar.Baz
aunmenu Top.T<Tab>abc
echo S(menu_info('Top.&File', '!'))
echo S(menu_get('Foo.Bar', 's'))
echo S(menu_get('Nope', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate &File &Fichier
0vmenu Z.b.c <C-W>w
nnoremenu ]Hidden.x <C-W>w
echo S(menu_get('Top.x'))
execute "normal! j"
emenu i PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu <silent> 10 Top.&File.&Save text <lt>x>
amenu enable Top.-sep-
cmenu <silent> Top.T<Tab>abc gg
iunmenu Top.A\.B
execute "normal! wvl"
emenu s Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('menu Top.x')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu Top.x.y
7vnoremenu Top.&File.&Save "agP
echo execute('omenu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu Foo.Baz
echo S(menu_info('PopUp', 'x'))
execute "normal! V"
1,3emenu n Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vunmenu Top.-sep-
tlmenu icon=foo.png Top.A\ B :let g:y = 2<CR>
0omenu icon=foo.png Top.A\.B :let g:y = 2<CR>
echo S(menu_get('Foo', 'a'))
echo execute('menu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu disable Top.&File.&Open<Tab>^O
7omenu <silent> <script> 10 Z.a <Cmd>let g:z = 3<CR>
echo S(menu_get('Foo.Bar'))
echo S(menu_get('Top.A B', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu Foo.Nope
tunmenu Top.A\ B
0noremenu <special> 0 Z.a <Cmd>let g:z = 3<CR>
7menu! <silent> Foo.-1- gg
tlmenu 20.Top.A\.B <Cmd>let g:z = 3<CR>
echo S(menu_get('Foo.Bar', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7nnoremenu icon=foo.png Top.A\.B gg
aunmenu Foo.Nope
7tlnoremenu Top.T<Tab>abc text <lt>x>
echo execute('amenu Foo.Bar')
echo execute('menu Foo.Bar')
emenu n Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu c Top
emenu s *
tmenu <script> Top.x.y tip two
vmenu Foo.Bar
menu <script> 3.4.5.6.7.8.9.1.2.3.4 Top.x.y gg
echo S(menu_get('Z', 'x'))
echo S(menu_get('Foo.Bar.Qux'))
echo S(menu_get('Top.x', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu <silent> <script> 20.Top.-sep- <Nop>
unmenu! Top.x.y
emenu o Foo.Bar.Nope
echo execute('menu Foo')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0inoremenu 0 PopUp.Foo ihello<Esc>
vmenu 3.4.5.6.7.8.9.1.2.3.4 Top.T<Tab>abc :let g:x = 1<CR>
smenu 10 ]Hidden.x <Nop>
echo S(menu_get('Top'))
echo S(menu_get(''))
execute "normal! j"
emenu s Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu Top.&&Amp
vmenu <script> 1000 Foo.Ba&r <C-W>w
noremenu 20.Top.&File.&Save <C-W>w
menu! enable Foo
unmenu! Foo.Baz
execute "normal! wvl"
2emenu n Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu Foo.Ba&r text <lt>x>
execute "normal! wvl"
emenu s Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top.A B', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu n Z.b.c
smenu <silent> <script> 10 PopUp.Foo <Nop>
xnoremenu <script> Top.&&Amp gg
menutranslate clear
0tmenu <silent> Top.A\ B a tip
echo execute('omenu Foo.Bar.Qux')
echo execute('omenu Foo.Bar')
echo S(menu_info('Z', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu 3.4.5.6.7.8.9.1.2.3.4 Z.a :let g:y = 2<CR>
7menu <silent> 0 Top.&File.&Open<Tab>^O <C-W>w
300anoremenu <silent> <script> Foo.Baz <Cmd>let g:z = 3<CR>
xmenu <silent> Top.-sep- ihello<Esc>
execute "normal! \<C-V>jl"
1,3emenu c Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top', 'x'))
echo S(menu_info('PopUp', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu Top
execute "normal! wvl"
2emenu Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! gg$v"
emenu i PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('PopUp', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! disable Foo.Ba&r
7menu 10 Top.A\ B ix<Esc>
cnoremenu <silent> <script> 10 Foo.Ba&r ihello<Esc>
emenu s PopUp.Foo
xnoremenu <special> 10.20 Z.b.c ix<Esc>
aunmenu Foo.Nope
echo execute('smenu ')
echo S(menu_get('', ''))
echo S(menu_info('Nope', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! <silent> <script> 5.5.5 Foo.Bar gg
cmenu 5.5.5 Foo.Baz gg
300menu! PopUp.Foo "agP
nnoremenu <silent> <script> 10 Top.x.y <C-W>w
0nmenu 5.5.5 Top.T<Tab>abc gg
echo S(menu_get('Top'))
echo S(menu_get('Top.x', 'a'))
echo S(menu_get('Foo.Bar', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate Top.x y
sunmenu Foo.Baz
vmenu <script> Top.&File.&Save <C-W>w
echo S(menu_info('Nope', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu 3.4.5.6.7.8.9.1.2.3.4 Foo gg
0noremenu! <silent> Top.-sep- :let g:y = 2<CR>
echo S(menu_get('Nope'))
2emenu c Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! <special> 5.5.5 Top.A\ B ihello<Esc>
300omenu <silent> 1000 Z.b.c gg
anoremenu <silent> Foo.Ba&r :let g:x = 1<CR>
menu enable Top.A\.B
amenu 3.4.5.6.7.8.9.1.2.3.4 PopUp.Bar.Baz <Nop>
tlunmenu Top.-sep-
echo S(menu_get('Top.A B'))
echo S(menu_info('Top.x', 'i'))
echo S(menu_get('', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300snoremenu <script> 10 Foo.Bar.Qux text <lt>x>
amenu disable ]Hidden.x
aunmenu Top.-sep-
amenu 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar ihello<Esc>
7xmenu <silent> <script> Foo.Bar.Qux <C-W>w
echo S(menu_get('PopUp', ''))
execute "normal! wvl"
emenu s Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0onoremenu <silent> <script> 1000 Z.a text <lt>x>
echo S(menu_info('Top.&File', '!'))
execute "normal! $"
emenu n Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
emenu n PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu Foo.Bar "agP
nnoremenu icon=foo.png 0 PopUp.Foo "agP
echo S(menu_info('Foo.Bar', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0nmenu icon=foo.png Top.A\ B ihello<Esc>
7snoremenu <silent> 5.5.5 Top.A\.B <C-W>w
300vmenu Foo.Bar.Qux :let g:x = 1<CR>
iunmenu Nope
echo S(menu_get('Nope'))
execute "normal! gg$v"
emenu c Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu Top.T<Tab>abc
cmenu icon=foo.png Top.A\.B ihello<Esc>
7tlmenu icon=foo.png Foo.Bar <Cmd>let g:z = 3<CR>
noremenu! <script> 3.4.5.6.7.8.9.1.2.3.4 Foo.Baz gg
amenu disable 
echo S(menu_get('Z'))
execute "normal! \<C-V>jl"
2emenu n Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! $"
1,2emenu s Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nunmenu Top.-sep-
noremenu! 1000 PopUp.Bar.Baz text <lt>x>
300xmenu <silent> <script> 10 Foo.Bar :let g:y = 2<CR>
echo S(menu_info('Foo.Bar', 'o'))
echo execute('tlmenu PopUp')
echo S(menu_info('Nope', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu <script> Z.a text <lt>x>
cmenu <special> Top.&File.&Save <Cmd>let g:z = 3<CR>
vmenu enable Foo.Bar.Qux
echo S(menu_info('Foo', 'c'))
echo S(menu_info('Top.&File', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu disable Top.A\ B
300onoremenu <script> Top.A\ B ihello<Esc>
ounmenu Foo.Bar
amenu 20 Top.A\ B
menutranslate x
1,3emenu i Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Foo.Bar', 'n'))
echo S(menu_get('Top.A B', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nunmenu Foo.Baz
tlunmenu Top.&File.&Save
300inoremenu icon=foo.png 0 Top.-sep- gg
tmenu Top.-sep- tip two
xmenu <silent> 3.4.5.6.7.8.9.1.2.3.4 Top.-sep- ihello<Esc>
echo S(menu_info('Foo.Bar', 'n'))
execute "normal! $"
%emenu v Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0menu! 20.Foo.-1- :let g:x = 1<CR>
snoremenu <script> 20.Top.&File.&Open<Tab>^O :let g:y = 2<CR>
emenu o Foo.Nope
snoremenu 0 ]Hidden.x text <lt>x>
emenu c Top.A\.B
noremenu <special> Top.x.y <C-W>w
execute "normal! $"
1,2emenu c Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! V"
%emenu n Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu <silent> <script> 20.Z.a :let g:y = 2<CR>
omenu <script> Z.a <Cmd>let g:z = 3<CR>
echo S(menu_info('PopUp', ''))
execute "normal! j"
1,3emenu v Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
emenu o Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu s ]Hidden.x
unmenu! .x
amenu Foo.-1-
tlnoremenu <special> 10.20 Foo.Baz :let g:x = 1<CR>
vmenu disable Top
echo S(menu_info('', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu Nope
smenu 10 ]Hidden.x gg
nmenu Top.&&Amp ix<Esc>
unmenu Z.a
0noremenu! <script> Top.T<Tab>abc ihello<Esc>
echo S(menu_get('', 'a'))
echo S(menu_info('Top', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu 20 Foo.Nope
300imenu PopUp.Bar.Baz <Nop>
0tlnoremenu Z.a "agP
echo S(menu_info('Foo.Bar', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu 20 PopUp.Foo
amenu 20.Top.&File.&Open<Tab>^O text <lt>x>
echo execute('tlmenu Foo')
echo S(menu_info('Foo.Bar.Qux', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu <silent> 1000 PopUp.Foo <C-W>w
7noremenu <script> Top.x.y "agP
execute "normal! wvl"
2emenu o Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('PopUp', 'tl'))
execute "normal! $"
emenu v Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0snoremenu Top.-sep- :let g:y = 2<CR>
emenu v Foo
noremenu! <special> 5.5.5 Top.A\.B <C-W>w
7noremenu! 10 Top.&File.&Save gg
echo execute('xmenu Top.&File')
emenu s Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top.A B', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
onoremenu <script> Z.b.c ix<Esc>
0menu <script> Foo.Bar.Qux text <lt>x>
300xnoremenu <special> Foo.Ba&r <C-W>w
menu! enable ]Hidden.x
echo S(menu_info('Top.x', ''))
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7cnoremenu Top.-sep- :let g:x = 1<CR>
0onoremenu Top.A\ B <Nop>
menu! enable Foo.Baz
echo execute('menu! ')
echo execute('xmenu PopUp')
execute "normal! \<C-V>jl"
%emenu PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
ounmenu Z.b.c
tmenu <silent> Top.A\ B a tip
1,3emenu PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
snoremenu Foo ihello<Esc>
vmenu <silent> <script> Top.-sep- gg
echo S(menu_get('Foo.Bar.Qux', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xunmenu Foo.Bar.Nope
amenu enable Top.T<Tab>abc
echo S(menu_get('Top.x', ''))
echo execute('omenu Z')
echo S(menu_get('Foo', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu 20 Top.A\ B
onoremenu Top.T<Tab>abc gg
smenu Top.&File.&Save :let g:x = 1<CR>
echo S(menu_get('Foo', 'i'))
echo S(menu_get('Foo', 'x'))
execute "normal! $"
2emenu v PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cnoremenu Foo.Ba&r gg
7inoremenu <special> Z.a :let g:y = 2<CR>
menu! <silent> Z.a "agP
xunmenu Z.a
inoremenu <script> 10.20 Foo.Baz ix<Esc>
tmenu PopUp.Foo
echo S(menu_get('PopUp', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vunmenu Top
0vnoremenu icon=foo.png PopUp.Foo :let g:x = 1<CR>
amenu enable Foo.Ba&r
tunmenu Foo.-1-
echo S(menu_get('Top.A B'))
echo S(menu_info('Top', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vunmenu Top
0noremenu icon=foo.png 20.PopUp.Bar.Baz "agP
xunmenu Foo.-1-
echo execute('smenu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu enable Top.x.y
vmenu disable Top.&&Amp
emenu n Top
nmenu <script> 1000 ]Hidden.x <C-W>w
300cmenu <silent> Z.b.c text <lt>x>
sunmenu Z.a
echo execute('imenu PopUp')
echo S(menu_get('Foo.Bar.Qux'))
echo S(menu_info('PopUp', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
iunmenu PopUp.Foo
0xnoremenu <script> 3.4.5.6.7.8.9.1.2.3.4 Top.A\.B :let g:x = 1<CR>
snoremenu <silent> 20.Foo.-1- ihello<Esc>
tlmenu 20.Top.T<Tab>abc ihello<Esc>
300imenu <script> 10 Foo.Bar gg
echo S(menu_info('PopUp', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu v Top.-sep-
7inoremenu Foo.Bar ix<Esc>
echo S(menu_get('', 'i'))
echo S(menu_get('Foo', '!'))
execute "normal! wvl"
1,3emenu Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu! Z.a
noremenu <silent> <script> Foo.-1- :let g:x = 1<CR>
sunmenu Foo.Bar
echo S(menu_get('Top', ''))
echo S(menu_get('Z', 't'))
echo S(menu_get('Nope', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu Top.T<Tab>abc
menu enable *
300anoremenu Foo gg
cnoremenu <script> 1000 PopUp.Bar.Baz text <lt>x>
emenu Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('PopUp', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu <special> 1000 Top.T<Tab>abc "agP
nmenu enable Z.a
1,2emenu v Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('omenu Nope')
echo S(menu_info('Foo', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
onoremenu <silent> <script> 10 Foo.Ba&r :let g:y = 2<CR>
omenu <special> 10 Foo.Bar <Cmd>let g:z = 3<CR>
300amenu Top.A\.B <Cmd>let g:z = 3<CR>
0noremenu 1000 Z.a :let g:y = 2<CR>
menu enable Top.&File.&Open<Tab>^O
echo S(menu_get('Foo.Bar'))
echo S(menu_get('Top.&File', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu! Foo.Nope
echo S(menu_get('Top.A B'))
echo S(menu_get('Foo'))
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300tlnoremenu <script> Foo.Bar ix<Esc>
7nnoremenu 3.4.5.6.7.8.9.1.2.3.4 Top.&File.&Save <Nop>
snoremenu <script> 5.5.5 Foo.Bar :let g:x = 1<CR>
echo S(menu_info('Z', 't'))
echo execute('omenu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu 1000 Foo.Baz text <lt>x>
ounmenu Top.&&Amp
tlnoremenu Z.a :let g:y = 2<CR>
amenu Top
tlmenu <script> Z.b.c "agP
echo execute('menu! Foo.Bar.Qux')
echo S(menu_info('Foo', '!'))
execute "normal! j"
2emenu o Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
snoremenu Top.T<Tab>abc :let g:x = 1<CR>
0noremenu! 5.5.5 Foo.-1- "agP
emenu i Top.T<Tab>abc
7imenu Foo.Baz <Cmd>let g:z = 3<CR>
amenu <script> 1000 Foo.-1- :let g:x = 1<CR>
xnoremenu 0 Top.A\.B ihello<Esc>
emenu c PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
emenu i Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu <silent> 10.20 Foo.-1- ix<Esc>
300nmenu <silent> <script> Top.A\ B <Nop>
anoremenu 0 Foo.Baz ihello<Esc>
300cmenu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar.Qux :let g:y = 2<CR>
unmenu! Foo.Ba&r
7inoremenu <script> 3.4.5.6.7.8.9.1.2.3.4 Z.b.c <Cmd>let g:z = 3<CR>
execute "normal! j"
emenu i Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Foo.Bar', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu Top
echo S(menu_get('Top.A B', 'a'))
echo S(menu_get('Foo.Bar'))
echo S(menu_info('Z', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu 20 
0onoremenu <special> 3.4.5.6.7.8.9.1.2.3.4 Top.T<Tab>abc "agP
smenu 5.5.5 Top.&File.&Save :let g:x = 1<CR>
0tlmenu <silent> Foo.-1- text <lt>x>
7omenu 3.4.5.6.7.8.9.1.2.3.4 PopUp.Bar.Baz ihello<Esc>
0cmenu icon=foo.png Top.A\.B <C-W>w
echo execute('amenu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu 20 PopUp.Bar.Baz
nmenu 0 Foo <Cmd>let g:z = 3<CR>
echo execute('nmenu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300onoremenu <script> Top.-sep- <Cmd>let g:z = 3<CR>
xnoremenu <special> 3.4.5.6.7.8.9.1.2.3.4 Foo gg
onoremenu 5.5.5 Z.a <Cmd>let g:z = 3<CR>
imenu <silent> 0 Top.&File.&Save ihello<Esc>
nmenu <script> 10 Top.A\.B :let g:y = 2<CR>
menu 20 Foo.Ba&r
echo S(menu_info('', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlnoremenu icon=foo.png 1000 ]Hidden.x "agP
tmenu Top.&&Amp
7smenu 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar.Qux :let g:y = 2<CR>
omenu <script> Top.&File.&Save "agP
sunmenu Top.T<Tab>abc
execute "normal! V"
emenu s Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top.A B', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu <special> 5.5.5 Foo.Bar.Qux "agP
cmenu <silent> <script> Z.b.c :let g:y = 2<CR>
xnoremenu Top.&File.&Open<Tab>^O :let g:x = 1<CR>
execute "normal! V"
emenu c Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! V"
emenu v Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
onoremenu Foo.Baz text <lt>x>
amenu Top.&&Amp
cnoremenu icon=foo.png 20.Z.b.c <C-W>w
0noremenu! Top.x.y "agP
vunmenu Top.&File.&Open<Tab>^O
300vmenu <silent> <script> PopUp.Bar.Baz :let g:x = 1<CR>
echo S(menu_get('Foo', ''))
echo S(menu_info('Top.A B', 'i'))
echo S(menu_get('Nope', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu <special> Top.T<Tab>abc ix<Esc>
menu disable Top
vunmenu Foo
vmenu enable ]Hidden.x
tlmenu <script> 0 Foo.-1- gg
cnoremenu 10 Foo.Bar ix<Esc>
echo S(menu_get('Top.&File', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300amenu 1000 PopUp.Foo :let g:y = 2<CR>
7noremenu! Foo.Baz :let g:y = 2<CR>
echo S(menu_info('Top.&File', 'v'))
echo execute('tlmenu Z')
echo execute('xmenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu <script> 10.20 Top.&&Amp a tip
imenu disable Top.A\.B
vnoremenu 10.20 Foo.Bar <Nop>
noremenu! <script> 10 Top.&&Amp ihello<Esc>
noremenu icon=foo.png 20.Foo :let g:y = 2<CR>
echo S(menu_info('Foo.Bar.Qux', 'i'))
echo execute('tmenu Top')
echo S(menu_info('Z', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu 5.5.5 Foo.Baz gg
amenu <silent> <script> Foo.Ba&r gg
unmenu Foo.Baz
imenu disable .x
smenu 10 Top.A\ B ihello<Esc>
echo S(menu_get('Nope'))
execute "normal! \<C-V>jl"
1,2emenu c Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! V"
1,3emenu Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu 10 Top.&File.&Open<Tab>^O ix<Esc>
1,3emenu i Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('menu! Top.A B')
echo execute('cmenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu 20 Foo
7smenu <silent> PopUp.Foo <Cmd>let g:z = 3<CR>
anoremenu <silent> 10.20 Top.A\.B :let g:x = 1<CR>
nmenu icon=foo.png 10 Foo.Baz ix<Esc>
nunmenu Foo.Ba&r
echo S(menu_info('Foo', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu disable Nope
0vmenu <special> Top.x.y ix<Esc>
unmenu! Top.T<Tab>abc
emenu x Top.A\ B
echo S(menu_get('PopUp', 't'))
echo S(menu_get('Top.x'))
echo S(menu_info('Foo', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nunmenu Top.T<Tab>abc
7noremenu! <special> 1000 ]Hidden.x "agP
amenu 20 Top.&&Amp
anoremenu <special> 10 Top.-sep- <C-W>w
onoremenu 20.PopUp.Bar.Baz <Nop>
echo execute('amenu Foo.Bar')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7nmenu <special> Foo.Baz text <lt>x>
menu disable Foo
vnoremenu icon=foo.png 5.5.5 Foo.-1- <Cmd>let g:z = 3<CR>
300tmenu <silent> <script> 1000 Foo a tip
300tlmenu <special> 0 Foo.Bar text <lt>x>
echo S(menu_get(''))
echo execute('imenu ')
echo S(menu_get('Foo.Bar'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0cmenu <silent> Top.T<Tab>abc :let g:y = 2<CR>
amenu 20 Top.x.y
tmenu Top.&File.&Open<Tab>^O tip two
iunmenu Top.-sep-
imenu icon=foo.png 10.20 ]Hidden.x gg
echo S(menu_get('Foo', 'tl'))
echo S(menu_get('Top.&File', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cnoremenu <script> Top.&&Amp ix<Esc>
7omenu icon=foo.png Top.T<Tab>abc <C-W>w
vmenu PopUp.Foo
300menu! <script> Top.&File.&Save gg
imenu 10 Top.&&Amp <Cmd>let g:z = 3<CR>
cmenu Top.x.y ix<Esc>
echo S(menu_get('Top.A B'))
echo S(menu_info('Foo.Bar.Qux', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7tlnoremenu <script> Foo.-1- :let g:y = 2<CR>
imenu <special> 5.5.5 Z.a ix<Esc>
echo S(menu_get('Top', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu Foo.Nope
execute "normal! $"
1,3emenu PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! \<C-V>jl"
2emenu s Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300nmenu <script> 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar.Qux "agP
imenu <special> 1000 Top.-sep- "agP
tmenu <silent> <script> 0 Z.b.c tip two
0noremenu icon=foo.png 10.20 Foo.Baz :let g:y = 2<CR>
7xnoremenu Foo.-1- gg
echo S(menu_info('Foo', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7anoremenu <silent> Top.&&Amp text <lt>x>
echo execute('menu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! icon=foo.png 0 Foo.Bar <C-W>w
echo S(menu_get('Top.&File', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
iunmenu PopUp.Bar.Baz
vunmenu Top.T<Tab>abc
menu! enable Foo
execute "normal! V"
emenu Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! gg$v"
emenu v Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! enable Top.x.y
300tlnoremenu <silent> Top.A\.B <C-W>w
smenu <silent> 1000 Z.b.c gg
snoremenu <script> Foo.-1- ihello<Esc>
onoremenu icon=foo.png 10 Foo "agP
execute "normal! $"
%emenu i Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Foo', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu 0 Foo.Baz ix<Esc>
tlnoremenu 10.20 Top.A\ B gg
7anoremenu icon=foo.png 10 Foo.-1- text <lt>x>
onoremenu <script> 5.5.5 Top.T<Tab>abc <Nop>
smenu <silent> <script> 10 Top.&File.&Open<Tab>^O <Cmd>let g:z = 3<CR>
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu <script> 20.PopUp.Bar.Baz <C-W>w
300tlmenu PopUp.Foo ihello<Esc>
7xnoremenu Top.-sep- text <lt>x>
echo execute('omenu Foo.Bar.Qux')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
snoremenu 0 Top.x.y <Nop>
xmenu <script> Top.A\ B "agP
smenu <script> 10 Z.a "agP
7vmenu 10 Top.A\ B text <lt>x>
echo execute('omenu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Top.A\.B ix<Esc>
0tlmenu <special> 1000 Top.&&Amp :let g:x = 1<CR>
7noremenu <special> 5.5.5 Top.T<Tab>abc ix<Esc>
cnoremenu <special> 1000 Z.a <Cmd>let g:z = 3<CR>
0noremenu 10.20 Foo.Bar <C-W>w
execute "normal! $"
1,2emenu c Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! gg$v"
emenu Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('amenu Z')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
iunmenu ]Hidden.x
7nnoremenu 1000 Foo.-1- gg
7xmenu <silent> <script> Foo :let g:x = 1<CR>
echo S(menu_get('Foo.Bar', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300menu! Z.a :let g:x = 1<CR>
7nmenu icon=foo.png 10 Top.T<Tab>abc :let g:x = 1<CR>
imenu disable Z.a
tlunmenu Top.&File.&Save
nmenu ]Hidden.x
7tmenu Z.b.c tip two
echo S(menu_get('', 'n'))
echo S(menu_info('Top.A B', 'a'))
echo execute('cmenu Top.x')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu 20 Nope
tlnoremenu 10.20 Z.a :let g:y = 2<CR>
echo S(menu_info('Foo', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu <silent> ]Hidden.x :let g:x = 1<CR>
nmenu disable PopUp.Foo
7nnoremenu icon=foo.png 1000 Z.b.c "agP
0noremenu! <special> Z.b.c :let g:x = 1<CR>
vunmenu Foo.Ba&r
snoremenu <script> 10 Foo.-1- <Nop>
echo S(menu_get('Top.x', 'o'))
echo S(menu_get('Top', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu <silent> 20.Top.&File.&Save <Cmd>let g:z = 3<CR>
tlmenu <special> 10.20 PopUp.Bar.Baz :let g:x = 1<CR>
300cmenu <special> Top.-sep- "agP
7menu <silent> 10 Top.T<Tab>abc "agP
menu icon=foo.png 5.5.5 Foo gg
echo S(menu_get('PopUp'))
echo S(menu_get('Top.&File', 's'))
echo S(menu_info('', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu <silent> Top.T<Tab>abc <Cmd>let g:z = 3<CR>
300noremenu! <silent> <script> 1000 Top.A\ B ix<Esc>
echo S(menu_get('Top.x', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu Foo.-1-
emenu s Foo.Bar
nnoremenu <special> 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar.Qux <Nop>
echo execute('omenu Foo.Bar')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0xnoremenu 3.4.5.6.7.8.9.1.2.3.4 Z.a ix<Esc>
execute "normal! \<C-V>jl"
emenu Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Foo', 'c'))
%emenu s Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu 5.5.5 Top.A\.B "agP
amenu enable *
300cmenu Top.-sep- "agP
echo S(menu_get('Nope'))
execute "normal! j"
emenu v Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu 20.Foo.Ba&r ihello<Esc>
echo execute('vmenu Foo.Bar')
echo execute('amenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7cnoremenu <silent> <script> Z.b.c "agP
300vnoremenu 3.4.5.6.7.8.9.1.2.3.4 Z.b.c ihello<Esc>
tlnoremenu Foo.Baz gg
echo S(menu_get('PopUp'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nunmenu Top
omenu 10.20 ]Hidden.x <C-W>w
amenu <script> Foo.Baz ihello<Esc>
300tmenu icon=foo.png 10 Top.A\.B tip two
tmenu 0 Foo a tip
sunmenu Foo.Bar.Nope
execute "normal! wvl"
1,3emenu n Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu enable Top.A\.B
nmenu enable Foo
vmenu enable .x
menu! disable Top.A\ B
smenu <silent> <script> 20.Foo ihello<Esc>
execute "normal! wvl"
emenu o Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! V"
1,2emenu Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu icon=foo.png 1000 Top.A\.B ix<Esc>
300nnoremenu 5.5.5 Foo.Ba&r :let g:y = 2<CR>
vnoremenu <silent> <script> 5.5.5 Foo.Bar.Qux :let g:y = 2<CR>
execute "normal! wvl"
%emenu v Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu i PopUp.Foo
noremenu! <silent> <script> Top.T<Tab>abc <C-W>w
xmenu 0 Top.A\.B <Nop>
7smenu <script> Top.T<Tab>abc :let g:x = 1<CR>
echo S(menu_get('Top.A B', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0anoremenu Top.A\ B text <lt>x>
onoremenu 3.4.5.6.7.8.9.1.2.3.4 Top.T<Tab>abc :let g:y = 2<CR>
iunmenu Top.A\.B
echo S(menu_info('Z', 's'))
execute "normal! $"
emenu c PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu Foo.Nope
omenu <script> 1000 PopUp.Bar.Baz ix<Esc>
echo S(menu_info('Nope', 'i'))
execute "normal! \<C-V>jl"
emenu Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('nmenu Top.&File')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu <silent> <script> Foo.Bar.Qux "agP
emenu i Foo
emenu n Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu Top.A\ B :let g:y = 2<CR>
7cmenu <silent> Top.-sep- :let g:x = 1<CR>
7menu! Top.&&Amp "agP
300anoremenu icon=foo.png Top.&File.&Save <C-W>w
nmenu enable Foo.Bar
0noremenu! <silent> <script> ]Hidden.x :let g:y = 2<CR>
echo S(menu_info('Top', ''))
echo S(menu_info('Top.x', 's'))
echo S(menu_get('Top.&File', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vunmenu Top.&&Amp
echo S(menu_get('Foo.Bar.Qux', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu <script> PopUp.Foo ihello<Esc>
snoremenu <silent> <script> 20.Foo.Bar.Qux ix<Esc>
amenu disable Foo.-1-
echo S(menu_get('Top.x', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu <silent> 10.20 Top.&File.&Open<Tab>^O <C-W>w
echo S(menu_info('Foo.Bar', ''))
2emenu c Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 Foo.-1-
echo S(menu_get('Foo', 'c'))
echo S(menu_get('Foo.Bar.Qux', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cnoremenu 10.20 Top.A\ B "agP
echo S(menu_info('Foo.Bar.Qux', 'tl'))
echo S(menu_get('Top.A B', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! <silent> <script> 1000 Z.b.c gg
smenu icon=foo.png Top.&File.&Save <Nop>
echo S(menu_info('Top', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7tlmenu <silent> <script> Top.T<Tab>abc <Cmd>let g:z = 3<CR>
0tmenu <special> Foo.Bar tip two
300vnoremenu 10 Foo.Bar.Qux text <lt>x>
inoremenu Foo.Ba&r :let g:x = 1<CR>
echo S(menu_get('Nope', 'a'))
echo S(menu_get('Nope', ''))
execute "normal! $"
2emenu i Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlmenu <special> Top.&File.&Open<Tab>^O <Nop>
menutranslate Bar B\ ar
smenu 10 Top.A\.B <Nop>
0cmenu PopUp.Foo ihello<Esc>
echo S(menu_get('Foo.Bar', 'v'))
echo S(menu_get('Foo.Bar'))
echo S(menu_get('Top.x', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! <silent> 5.5.5 Z.b.c :let g:y = 2<CR>
echo S(menu_get('Foo.Bar'))
echo S(menu_get('Top.A B', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu Foo.Nope
menu! disable Foo.Bar.Nope
emenu c .x
300vmenu icon=foo.png PopUp.Foo ix<Esc>
smenu 10.20 Top.A\ B gg
echo execute('imenu Top.&File')
echo S(menu_get('PopUp'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu <special> 1000 PopUp.Bar.Baz :let g:x = 1<CR>
menutranslate Bar B\ ar
300menu! <special> ]Hidden.x ix<Esc>
echo S(menu_get('Top'))
echo S(menu_get('Nope', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu Z.a
menu! ]Hidden.x
300tmenu <silent> <script> 20.Z.b.c tip two
cnoremenu <silent> 0 Foo.Ba&r <C-W>w
cunmenu .x
execute "normal! \<C-V>jl"
1,2emenu c PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top.A B', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300menu <script> Top.-sep- :let g:x = 1<CR>
aunmenu Foo.Bar
amenu 0 ]Hidden.x "agP
300tlnoremenu ]Hidden.x ihello<Esc>
cmenu 5.5.5 Z.b.c <Nop>
echo execute('amenu Top.x')
echo S(menu_get('Top.&File', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7snoremenu <silent> Top.&&Amp text <lt>x>
nmenu <silent> <script> 10 Top.&File.&Open<Tab>^O ix<Esc>
0omenu <script> 20.Z.a "agP
nnoremenu <special> 1000 ]Hidden.x <Cmd>let g:z = 3<CR>
7tlmenu <silent> Top.T<Tab>abc <C-W>w
execute "normal! gg$v"
1,2emenu v Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('tmenu Foo')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
onoremenu Top.-sep- <Nop>
echo S(menu_get('Nope', 'i'))
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0xmenu <silent> <script> Foo.Baz <C-W>w
iunmenu PopUp.Foo
vmenu <silent> <script> 20.]Hidden.x text <lt>x>
emenu Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top', 'a'))
echo execute('amenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu <special> 20.Z.a a tip
tlunmenu Foo
echo S(menu_info('Z', 's'))
echo S(menu_info('Nope', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
sunmenu Foo
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu 10 Foo.Bar text <lt>x>
echo S(menu_get('Top.x', ''))
echo S(menu_info('Nope', ''))
echo execute('menu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
sunmenu Top.&File.&Save
nmenu 20 Foo.-1-
xunmenu Z.a
smenu Foo.-1- <C-W>w
nmenu <special> 1000 ]Hidden.x text <lt>x>
execute "normal! j"
1,2emenu n Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 0 Top.A\.B :let g:x = 1<CR>
echo S(menu_get('Top.A B', 'tl'))
echo S(menu_info('Foo.Bar', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu <script> Top.&&Amp gg
7onoremenu <special> Top.&File.&Open<Tab>^O <Cmd>let g:z = 3<CR>
7cnoremenu <script> 5.5.5 Top.&File.&Open<Tab>^O ix<Esc>
300snoremenu <silent> ]Hidden.x gg
emenu x ]Hidden.x
snoremenu <special> 0 Top.A\ B gg
echo S(menu_get('Nope', 'n'))
echo S(menu_info('Top.x', 'x'))
execute "normal! j"
%emenu v Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vunmenu PopUp.Foo
echo S(menu_info('Foo.Bar', '!'))
echo S(menu_get('Foo', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu enable Top.&File.&Save
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu icon=foo.png 5.5.5 Top.x.y ihello<Esc>
echo S(menu_get('Top', 'i'))
echo S(menu_info('PopUp', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
iunmenu Top.x.y
vmenu PopUp.Foo <Nop>
vnoremenu <special> 10 Top.T<Tab>abc <Cmd>let g:z = 3<CR>
vnoremenu 3.4.5.6.7.8.9.1.2.3.4 ]Hidden.x <C-W>w
echo S(menu_get('Top.A B', ''))
echo S(menu_get('Top'))
echo S(menu_info('Top.A B', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nunmenu Top.&File.&Open<Tab>^O
menu! 5.5.5 Top.&File.&Open<Tab>^O text <lt>x>
echo S(menu_info('Top.&File', 's'))
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu disable Top.&&Amp
echo S(menu_info('Top.x', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7cnoremenu <special> Top.&File.&Save text <lt>x>
menu 20 ]Hidden.x
echo S(menu_info('Foo.Bar.Qux', '!'))
emenu i Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! V"
%emenu s Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! Foo.Ba&r
echo S(menu_info('Foo.Bar', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0xnoremenu <silent> Z.b.c <C-W>w
echo S(menu_get('Z', '!'))
echo S(menu_info('Top.A B', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! 20.Z.b.c text <lt>x>
0tlnoremenu <special> 20.Z.b.c gg
echo execute('vmenu Top.&File')
echo S(menu_get('', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu <script> 0 Top.A\ B :let g:y = 2<CR>
anoremenu Foo <Nop>
0imenu icon=foo.png 20.Foo "agP
echo S(menu_get('Foo', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu v Foo.Nope
300vnoremenu <special> Foo.Bar.Qux ihello<Esc>
emenu s Top.A\ B
300amenu icon=foo.png Foo.Ba&r :let g:y = 2<CR>
echo S(menu_info('Z', 'i'))
echo S(menu_info('Z', '!'))
echo S(menu_info('Top', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu icon=foo.png Top.-sep- "agP
amenu 20 Foo.Baz
echo S(menu_get('Foo.Bar', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
iunmenu PopUp.Bar.Baz
0snoremenu icon=foo.png Foo ix<Esc>
%emenu i Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('menu Top.x')
echo execute('xmenu Top.&File')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu enable .x
echo S(menu_get('Foo', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu 1000 Top.A\ B ix<Esc>
amenu 20 PopUp.Foo
noremenu! icon=foo.png Top.A\ B gg
anoremenu 1000 Foo.Baz ihello<Esc>
echo S(menu_info('Foo.Bar', 'a'))
execute "normal! $"
emenu n Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu <script> 5.5.5 Foo.Ba&r ix<Esc>
nmenu disable Top.-sep-
unmenu ]Hidden.x
unmenu .x
echo S(menu_get('PopUp', 'i'))
execute "normal! j"
emenu s Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7noremenu 5.5.5 Top.T<Tab>abc <C-W>w
vmenu 5.5.5 Top.&&Amp gg
amenu enable *
tlmenu <silent> Top.&File.&Open<Tab>^O gg
echo execute('smenu Top.A B')
execute "normal! wvl"
emenu n Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! \<C-V>jl"
emenu n Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu Foo
300vmenu <special> Foo.Ba&r "agP
noremenu Top.&&Amp
echo S(menu_get('Z', 's'))
execute "normal! $"
emenu v Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7omenu <silent> <script> 10.20 Z.b.c gg
noremenu 1000 Top.-sep- <Nop>
snoremenu 20.]Hidden.x ix<Esc>
nnoremenu 3.4.5.6.7.8.9.1.2.3.4 Z.b.c <Cmd>let g:z = 3<CR>
0menu! ]Hidden.x <Cmd>let g:z = 3<CR>
echo execute('omenu Z')
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7amenu <silent> <script> Foo.Baz gg
tmenu Top.x.y
noremenu! 3.4.5.6.7.8.9.1.2.3.4 Foo.Ba&r :let g:x = 1<CR>
tlmenu 10 PopUp.Foo ix<Esc>
cmenu 10 Top.&File.&Open<Tab>^O :let g:x = 1<CR>
0anoremenu icon=foo.png Top.&&Amp :let g:y = 2<CR>
echo S(menu_info('Top', 'n'))
echo S(menu_get('Top', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu enable Z.a
echo S(menu_get('Top'))
echo S(menu_info('Top', 'n'))
echo S(menu_get('', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Top.A\ B <C-W>w
nmenu disable 
aunmenu Foo.Ba&r
menutranslate &File &Fichier
sunmenu 
execute "normal! j"
%emenu v Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('imenu Z')
echo S(menu_get('Top.&File', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu 20.Foo :let g:x = 1<CR>
execute "normal! wvl"
emenu o Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0xnoremenu <silent> <script> Top.&File.&Save :let g:x = 1<CR>
tlmenu <script> Foo.Bar.Qux <C-W>w
echo S(menu_info('', 'v'))
echo S(menu_get('Top.x', 'c'))
echo S(menu_get('PopUp', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tunmenu Foo.Bar.Nope
menu <silent> 1000 Top.&File.&Save <Cmd>let g:z = 3<CR>
echo execute('menu ')
echo execute('omenu Top.&File')
echo execute('vmenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate Foo Fu
0smenu <special> PopUp.Foo "agP
menu Top.&File.&Open<Tab>^O
300inoremenu icon=foo.png Foo.Baz <Cmd>let g:z = 3<CR>
cnoremenu <special> 10.20 Z.b.c gg
echo S(menu_get('PopUp'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu <silent> 1000 Top.T<Tab>abc <C-W>w
0xmenu <script> Top.A\ B <Nop>
7vmenu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Top.-sep- gg
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu o Foo.Nope
0onoremenu Foo.Baz ihello<Esc>
amenu .x
echo execute('imenu Z')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu 20.Top.T<Tab>abc ix<Esc>
menu! 20.Foo.Ba&r "agP
ounmenu Top.x.y
echo S(menu_get('Top.A B', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
snoremenu <silent> <script> 10 Top.A\.B :let g:y = 2<CR>
noremenu Foo.Bar
menutranslate
xunmenu ]Hidden.x
noremenu <silent> <script> Top.T<Tab>abc "agP
echo S(menu_get('', ''))
execute "normal! \<C-V>jl"
%emenu Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu enable Top.&&Amp
echo S(menu_get('PopUp', 't'))
execute "normal! j"
2emenu n Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Z', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! <silent> Top.-sep- :let g:y = 2<CR>
cnoremenu 1000 Foo gg
omenu <silent> <script> 10 PopUp.Foo ix<Esc>
smenu 5.5.5 Top.-sep- <Cmd>let g:z = 3<CR>
echo S(menu_get('Top.A B', ''))
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! 10.20 Foo text <lt>x>
0inoremenu <script> Top.A\ B :let g:y = 2<CR>
300xnoremenu icon=foo.png 5.5.5 Z.b.c text <lt>x>
noremenu! 3.4.5.6.7.8.9.1.2.3.4 Top.&File.&Open<Tab>^O :let g:x = 1<CR>
300cnoremenu <silent> <script> 5.5.5 Foo.Baz <Cmd>let g:z = 3<CR>
echo S(menu_get('Top.x'))
echo S(menu_info('Foo.Bar', ''))
execute "normal! \<C-V>jl"
%emenu n Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu 0 Foo.Bar "agP
0cnoremenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar "agP
tlnoremenu 10.20 Top.x.y ihello<Esc>
imenu disable Nope
amenu disable Top.T<Tab>abc
7tmenu icon=foo.png Foo.Baz tip two
execute "normal! wvl"
2emenu n Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlmenu <script> 3.4.5.6.7.8.9.1.2.3.4 Z.b.c :let g:x = 1<CR>
echo S(menu_get('Z'))
echo S(menu_get('Nope', 'tl'))
echo S(menu_info('Foo.Bar.Qux', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu 10 Z.b.c gg
echo S(menu_get('PopUp'))
emenu Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7inoremenu Foo.Baz :let g:x = 1<CR>
emenu v Foo.Bar.Nope
emenu s PopUp.Foo
smenu Top.T<Tab>abc "agP
menu <special> 10.20 Top.x.y <Cmd>let g:z = 3<CR>
echo S(menu_get('Foo.Bar.Qux'))
echo S(menu_get('Top.x', ''))
emenu v Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0inoremenu 3.4.5.6.7.8.9.1.2.3.4 PopUp.Bar.Baz text <lt>x>
vmenu <script> 10.20 Z.a ihello<Esc>
echo S(menu_get('Top'))
echo S(menu_get('Top'))
echo S(menu_get('Top.&File', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7tmenu <silent> <script> Top.&&Amp tip two
0nnoremenu <script> PopUp.Foo gg
vmenu 1000 Foo.Ba&r :let g:x = 1<CR>
execute "normal! wvl"
2emenu i Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! j"
1,2emenu o Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0xnoremenu <special> ]Hidden.x "agP
echo S(menu_get('Top.A B'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0vmenu 5.5.5 Top.A\ B <C-W>w
xnoremenu <silent> <script> 10 Z.a ihello<Esc>
aunmenu Top.-sep-
menu Top.A\.B <Nop>
echo S(menu_get('Top.&File', ''))
echo S(menu_info('Top.A B', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! Foo.Bar "agP
echo S(menu_info('Top.&File', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu 3.4.5.6.7.8.9.1.2.3.4 Top.x.y <Cmd>let g:z = 3<CR>
0cmenu <script> PopUp.Foo text <lt>x>
echo S(menu_info('Nope', 'n'))
execute "normal! \<C-V>jl"
%emenu Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! V"
emenu o Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7xnoremenu <silent> Top.T<Tab>abc <Cmd>let g:z = 3<CR>
tmenu <silent> <script> 20.Foo.Bar.Qux a tip
7noremenu 10 Z.b.c ix<Esc>
0menu! <silent> Foo.Bar <Cmd>let g:z = 3<CR>
imenu <script> PopUp.Bar.Baz "agP
amenu PopUp.Bar.Baz ihello<Esc>
echo S(menu_info('Top.A B', 'a'))
emenu n Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0noremenu! Foo.Baz ix<Esc>
snoremenu <silent> <script> 5.5.5 Foo.Bar text <lt>x>
tunmenu Top.T<Tab>abc
cunmenu Top.x.y
echo S(menu_get('Foo', 'o'))
echo execute('cmenu Nope')
1,3emenu o Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlmenu icon=foo.png 5.5.5 Top.&&Amp ihello<Esc>
nmenu enable Top.&&Amp
smenu icon=foo.png 5.5.5 PopUp.Foo :let g:y = 2<CR>
echo S(menu_get('Top.x', 'c'))
echo S(menu_info('Foo.Bar', 'v'))
1,3emenu v Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300menu <silent> 3.4.5.6.7.8.9.1.2.3.4 Top.&File.&Save gg
xnoremenu icon=foo.png 0 Top.A\ B <Nop>
xmenu <special> 5.5.5 Top.A\.B <Nop>
tmenu Top.A\ B
0tmenu Z.b.c a tip
inoremenu icon=foo.png ]Hidden.x <Cmd>let g:z = 3<CR>
echo S(menu_get('Top.A B'))
execute "normal! gg$v"
1,2emenu c Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7nmenu <special> Foo.Bar.Qux <Cmd>let g:z = 3<CR>
imenu Z.a <C-W>w
menu! icon=foo.png 20.Top.x.y :let g:x = 1<CR>
vunmenu Top.T<Tab>abc
execute "normal! V"
1,2emenu i Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('tmenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
aunmenu Top.&&Amp
menu <silent> <script> 5.5.5 Top.&&Amp gg
menu disable Foo.Bar
tlunmenu Foo.Baz
onoremenu PopUp.Foo gg
emenu x Top
execute "normal! wvl"
emenu Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get(''))
execute "normal! wvl"
1,3emenu c Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu <silent> 0 Top.&File.&Save <Cmd>let g:z = 3<CR>
inoremenu <silent> <script> Top.x.y <Nop>
0menu <script> Top.-sep- <Cmd>let g:z = 3<CR>
imenu disable Top
xnoremenu <special> Foo.Ba&r :let g:y = 2<CR>
300inoremenu <script> 20.Foo.Bar :let g:x = 1<CR>
echo S(menu_get('Top.&File', 'c'))
echo S(menu_get('Nope'))
echo execute('vmenu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu PopUp.Bar.Baz
7cnoremenu <silent> <script> Foo <C-W>w
300menu icon=foo.png 5.5.5 Z.b.c gg
imenu enable Foo.Bar.Nope
cunmenu Top.x.y
echo S(menu_info('Nope', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu 20.Top.&&Amp :let g:y = 2<CR>
vnoremenu Top.x.y <C-W>w
menu enable Foo.Nope
omenu <silent> 10 Top.-sep- ix<Esc>
echo execute('menu! Top')
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu <special> 20.Top.&File.&Save ix<Esc>
tlmenu Z.b.c <Nop>
300onoremenu <silent> Top.-sep- ix<Esc>
menu 20 Top.x.y
amenu 20 PopUp.Bar.Baz
vmenu enable Foo.Bar.Nope
echo S(menu_info('Nope', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu i Top.&File.&Save
nunmenu Foo.-1-
cnoremenu <special> 10.20 PopUp.Bar.Baz <C-W>w
noremenu <silent> Foo.Baz <Cmd>let g:z = 3<CR>
execute "normal! j"
emenu c Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! gg$v"
emenu PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0omenu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Top.&&Amp gg
execute "normal! V"
2emenu i Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('smenu Foo.Bar')
echo S(menu_get('Foo.Bar', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu t .x
emenu i Top.x.y
amenu 20 Top.-sep-
echo S(menu_get('', 'a'))
echo S(menu_info('Top.&File', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0noremenu 10 Top.x.y <Cmd>let g:z = 3<CR>
menu! Top.A\ B
vunmenu PopUp.Bar.Baz
0snoremenu <special> 20.Foo.Bar :let g:x = 1<CR>
echo execute('xmenu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
sunmenu PopUp.Bar.Baz
0menu! <silent> Top.&File.&Save :let g:x = 1<CR>
inoremenu 10 Top.&&Amp <Nop>
tmenu Top.&File.&Save
300noremenu <silent> <script> ]Hidden.x ix<Esc>
1,3emenu s Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.&File'))
execute "normal! V"
%emenu o PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu enable Top.-sep-
omenu <script> 1000 Top.&File.&Save ihello<Esc>
cnoremenu 10.20 Top.-sep- :let g:y = 2<CR>
tlunmenu Z.a
echo S(menu_get('Nope'))
echo S(menu_info('Top.&File', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate Bar B\ ar
echo S(menu_info('Z', 'c'))
echo S(menu_info('Top', 'x'))
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! 1000 Z.a <C-W>w
300menu Top.A\.B :let g:y = 2<CR>
300xnoremenu <special> 10 Top.x.y <Nop>
smenu <silent> <script> 1000 Foo.-1- text <lt>x>
emenu c Top.T<Tab>abc
cnoremenu Foo.-1- ihello<Esc>
echo S(menu_info('Top.x', 'tl'))
echo S(menu_get('Top.A B', 'a'))
echo S(menu_info('Top.A B', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu n Top.&&Amp
300vnoremenu <special> Top.A\.B ihello<Esc>
vnoremenu <silent> <script> 20.Foo <Nop>
imenu enable Z.a
echo execute('cmenu Z')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu 20.Foo.Bar <C-W>w
emenu c Top.x.y
ounmenu Top.-sep-
xmenu 5.5.5 Foo.Ba&r gg
echo S(menu_get('Top.A B', 't'))
echo S(menu_get('Top.&File'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu 10 Foo.Baz ix<Esc>
echo S(menu_info('Top.A B', 'i'))
echo execute('menu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu i Z.b.c
300xnoremenu Top.&File.&Save text <lt>x>
echo execute('imenu Nope')
echo execute('cmenu Nope')
execute "normal! wvl"
1,3emenu c Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300tmenu icon=foo.png 5.5.5 Top.&&Amp tip two
noremenu! 5.5.5 Top.&File.&Open<Tab>^O <C-W>w
xnoremenu <special> ]Hidden.x "agP
0onoremenu Top.&File.&Open<Tab>^O "agP
imenu 10 Top.&File.&Save <Nop>
sunmenu Nope
echo S(menu_info('Top', 'i'))
execute "normal! wvl"
1,2emenu o Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0onoremenu <script> Top.T<Tab>abc <C-W>w
0amenu 10.20 Foo.Ba&r <Nop>
cnoremenu Foo.Ba&r <Cmd>let g:z = 3<CR>
300nnoremenu <silent> Foo.Bar ix<Esc>
echo S(menu_get('Top'))
execute "normal! wvl"
1,2emenu v PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu c Top.&File.&Save
nmenu disable Foo.Nope
noremenu! 10.20 Foo.-1- ihello<Esc>
7anoremenu 5.5.5 Top.-sep- <C-W>w
omenu <silent> 10.20 Foo.Baz :let g:y = 2<CR>
echo S(menu_get('Top.&File', 'i'))
echo execute('smenu PopUp')
echo execute('menu Foo.Bar.Qux')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cunmenu PopUp.Bar.Baz
ounmenu Foo.Baz
nmenu disable Foo
imenu <special> 10 Top.A\.B <Cmd>let g:z = 3<CR>
echo S(menu_get('Z', 's'))
echo S(menu_info('Top', 'o'))
echo S(menu_get('Top.&File', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu 20 Foo.Bar.Qux
300cmenu <script> Foo.Bar :let g:x = 1<CR>
nmenu disable PopUp.Bar.Baz
tunmenu Top
300menu! icon=foo.png Foo.Bar "agP
7onoremenu <script> 3.4.5.6.7.8.9.1.2.3.4 Top.A\ B :let g:x = 1<CR>
2emenu Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.&File'))
execute "normal! gg$v"
emenu i Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu icon=foo.png PopUp.Bar.Baz a tip
emenu v Foo.Bar.Qux
nunmenu 
tmenu Z.b.c a tip
amenu <silent> Foo.Bar :let g:y = 2<CR>
emenu i 
echo S(menu_get('Top.&File'))
echo execute('cmenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu t Z.b.c
cunmenu PopUp.Bar.Baz
unmenu! Nope
echo execute('xmenu Top.&File')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu icon=foo.png Top.&File.&Save "agP
onoremenu icon=foo.png 1000 Foo.Bar.Qux :let g:y = 2<CR>
snoremenu <script> 5.5.5 Z.a :let g:x = 1<CR>
execute "normal! j"
emenu c Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu 5.5.5 Foo <C-W>w
300vnoremenu <special> ]Hidden.x <C-W>w
echo S(menu_info('Foo.Bar.Qux', 'n'))
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7nmenu <silent> Top.&File.&Save :let g:x = 1<CR>
execute "normal! j"
%emenu i Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300nnoremenu Top.A\ B ix<Esc>
unmenu! .x
7onoremenu icon=foo.png PopUp.Bar.Baz <C-W>w
vnoremenu <special> Foo.Bar <C-W>w
7omenu <silent> <script> 5.5.5 Z.b.c <C-W>w
1,2emenu i Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu <special> PopUp.Foo <Cmd>let g:z = 3<CR>
vnoremenu icon=foo.png 10.20 Top.&File.&Save :let g:x = 1<CR>
menu! disable Top.T<Tab>abc
amenu disable Top.&File.&Save
echo S(menu_get('Top.&File', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu icon=foo.png 20.Foo <C-W>w
emenu v Top.&&Amp
emenu t Top.A\ B
menu! Top.T<Tab>abc ihello<Esc>
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7menu <script> 1000 Top.&File.&Open<Tab>^O "agP
vmenu Z.a
tmenu Top.T<Tab>abc
emenu i Top.-sep-
onoremenu <script> 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar.Qux <Nop>
echo S(menu_info('Top.x', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu ]Hidden.x
aunmenu Foo.Nope
echo execute('menu Z')
echo S(menu_get('Foo', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0tlnoremenu <special> Top.x.y <Nop>
echo S(menu_get('Top.x', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0noremenu! <script> Top.A\ B <Cmd>let g:z = 3<CR>
execute "normal! \<C-V>jl"
emenu n Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Top.T<Tab>abc <C-W>w
noremenu! 1000 Foo.Baz text <lt>x>
xmenu icon=foo.png Top.A\ B :let g:x = 1<CR>
smenu icon=foo.png Foo.Baz text <lt>x>
menu! enable Top.x.y
echo execute('tmenu Z')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu enable Top.A\.B
execute "normal! \<C-V>jl"
emenu v Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! \<C-V>jl"
1,3emenu i Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0noremenu! icon=foo.png Foo.Ba&r :let g:y = 2<CR>
vnoremenu 5.5.5 ]Hidden.x "agP
300menu! PopUp.Foo "agP
amenu 20.Top.&File.&Open<Tab>^O text <lt>x>
noremenu! ]Hidden.x gg
7snoremenu Z.b.c <Nop>
echo S(menu_get('Z', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu <silent> <script> 1000 Foo.Bar ihello<Esc>
noremenu <silent> <script> PopUp.Foo ihello<Esc>
echo S(menu_get('Top.A B', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300tlnoremenu Foo.Ba&r "agP
300tlnoremenu <silent> 10.20 Top.A\.B "agP
imenu enable Foo.Nope
emenu x Z.a
echo S(menu_info('', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu disable Top.T<Tab>abc
vnoremenu 5.5.5 ]Hidden.x gg
echo S(menu_get('Top.A B'))
echo S(menu_get('Z', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
onoremenu <silent> <script> 5.5.5 Foo.Baz ihello<Esc>
amenu Top.&File.&Save
0onoremenu Top.&File.&Save :let g:x = 1<CR>
unmenu! 
echo S(menu_info('Foo.Bar', 'i'))
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nunmenu PopUp.Bar.Baz
unmenu! Z.a
300tmenu <script> Top.A\.B tip two
menu! enable Foo.Bar.Qux
snoremenu <script> 10 ]Hidden.x text <lt>x>
snoremenu <script> Foo.Bar.Qux <Nop>
echo S(menu_info('PopUp', '!'))
echo S(menu_get('Foo', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu disable Z.b.c
menu disable 
7tlnoremenu icon=foo.png Foo.-1- :let g:y = 2<CR>
execute "normal! j"
1,2emenu Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu icon=foo.png 1000 PopUp.Foo ihello<Esc>
vmenu <silent> 10 Top.A\ B text <lt>x>
emenu t Top
300nmenu Foo.Bar.Qux "agP
0smenu <script> Foo <C-W>w
omenu 3.4.5.6.7.8.9.1.2.3.4 Foo.Ba&r "agP
echo S(menu_get('PopUp', ''))
echo S(menu_info('PopUp', 't'))
echo S(menu_get('Foo.Bar', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0imenu 20.PopUp.Foo <Nop>
noremenu! <script> PopUp.Bar.Baz "agP
echo S(menu_info('PopUp', 'o'))
echo S(menu_get('', 'o'))
echo S(menu_get('Nope'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tunmenu Top.T<Tab>abc
aunmenu Top.&&Amp
aunmenu Foo.Baz
7onoremenu <silent> <script> 5.5.5 Top.&&Amp <Cmd>let g:z = 3<CR>
cmenu 20.Foo.Baz <Cmd>let g:z = 3<CR>
echo S(menu_info('Top.A B', 'v'))
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
snoremenu 0 Foo gg
menu enable Foo.Bar.Nope
amenu enable Z.b.c
emenu x PopUp.Foo
7onoremenu icon=foo.png Top.&&Amp <C-W>w
onoremenu 3.4.5.6.7.8.9.1.2.3.4 ]Hidden.x <Nop>
echo S(menu_info('Foo.Bar', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300vmenu 20.Top.T<Tab>abc <Cmd>let g:z = 3<CR>
echo S(menu_get('PopUp', '!'))
echo S(menu_info('Top.&File', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! 10 Z.b.c gg
xmenu 20.Z.b.c ix<Esc>
echo S(menu_get('Top.x', 'tl'))
execute "normal! \<C-V>jl"
1,2emenu PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! j"
emenu n Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu *
tmenu 3.4.5.6.7.8.9.1.2.3.4 Top.&File.&Save tip two
menutranslate x
menu 20 Foo.Nope
ounmenu Nope
emenu t Top.&File.&Save
echo S(menu_get('Foo.Bar.Qux'))
echo execute('tlmenu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0inoremenu <silent> Z.a gg
menu! Top.&File.&Open<Tab>^O :let g:y = 2<CR>
vnoremenu <special> 5.5.5 Top.&File.&Save gg
onoremenu <script> 1000 Top.&File.&Open<Tab>^O ihello<Esc>
snoremenu <script> 1000 Foo.Ba&r gg
cunmenu Top.T<Tab>abc
echo execute('menu Top.&File')
echo S(menu_get('Top'))
echo execute('nmenu Foo.Bar')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0tlmenu PopUp.Bar.Baz ihello<Esc>
menu! 10.20 Top.&&Amp ihello<Esc>
0noremenu! icon=foo.png Foo.-1- "agP
smenu <special> 1000 Top.x.y gg
echo S(menu_get('Top.x', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0inoremenu 1000 Foo.Baz <C-W>w
0snoremenu <special> Foo.Baz <Nop>
execute "normal! V"
2emenu n Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu Top.&&Amp
imenu <silent> <script> Top.x.y <Nop>
amenu 20 
execute "normal! \<C-V>jl"
%emenu n Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu Top.x.y :let g:y = 2<CR>
echo S(menu_get('Top.A B', 'o'))
echo S(menu_get('Top.x', 's'))
execute "normal! $"
%emenu o Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu v ]Hidden.x
onoremenu 3.4.5.6.7.8.9.1.2.3.4 Top.x.y "agP
emenu v Top.&File.&Open<Tab>^O
amenu 0 Top.-sep- ix<Esc>
echo execute('smenu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! 20.Foo.-1- <Nop>
xmenu <silent> 10 Foo :let g:x = 1<CR>
emenu s Top
nmenu <silent> 1000 ]Hidden.x :let g:x = 1<CR>
emenu c Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! \<C-V>jl"
2emenu v Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu 10.20 Z.b.c gg
execute "normal! gg$v"
emenu v Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! \<C-V>jl"
emenu i Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu <silent> <script> Z.a "agP
smenu 3.4.5.6.7.8.9.1.2.3.4 Z.a ix<Esc>
nmenu 20 Foo.Ba&r
noremenu! 3.4.5.6.7.8.9.1.2.3.4 Top.x.y <Cmd>let g:z = 3<CR>
emenu o Top
onoremenu <script> PopUp.Foo text <lt>x>
echo S(menu_get('Top', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7menu <script> ]Hidden.x ihello<Esc>
7snoremenu 10 Top.A\.B gg
nmenu disable Top.&File.&Open<Tab>^O
menutranslate &File &Fichier
cnoremenu <silent> 10 Top.A\ B <Nop>
iunmenu Top.&File.&Save
echo S(menu_get('Top'))
echo S(menu_info('Top', 's'))
echo S(menu_get('PopUp', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu Foo.Bar.Qux
emenu x Foo.Nope
menu <silent> 5.5.5 Top.A\ B :let g:x = 1<CR>
emenu c PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu Nope
7smenu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Top.A\.B <Nop>
vmenu <silent> <script> Top.&File.&Open<Tab>^O <Cmd>let g:z = 3<CR>
tmenu .x
1,3emenu Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300xmenu icon=foo.png Foo.Bar "agP
xnoremenu <silent> <script> 10 Foo :let g:y = 2<CR>
echo S(menu_get('Z'))
echo S(menu_get('Top.&File', 's'))
execute "normal! \<C-V>jl"
%emenu Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu x Foo
menu 
imenu 10 Top.x.y text <lt>x>
echo S(menu_info('Foo', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! enable Nope
0onoremenu 1000 Z.a :let g:x = 1<CR>
omenu <special> Top.A\.B <Nop>
inoremenu <silent> 5.5.5 Foo.-1- <Cmd>let g:z = 3<CR>
menutranslate Top.x y
amenu 20 Foo.Nope
echo S(menu_get('Nope'))
echo S(menu_info('PopUp', 'x'))
echo S(menu_info('Top.A B', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate Top.x y
tlunmenu Foo
nunmenu Top.A\ B
vmenu enable Foo.Bar.Nope
0vmenu <special> Foo.Baz :let g:x = 1<CR>
menu! disable Foo.Bar
echo S(menu_get('Foo'))
echo S(menu_info('Top.x', 'n'))
2emenu n Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu enable PopUp.Foo
execute "normal! V"
1,3emenu Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.&File', ''))
echo execute('imenu Foo.Bar.Qux')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu Foo.-1-
emenu t Foo.Nope
anoremenu Top.-sep- text <lt>x>
emenu i Top.&File.&Open<Tab>^O
amenu 3.4.5.6.7.8.9.1.2.3.4 Z.b.c <Cmd>let g:z = 3<CR>
nmenu enable Foo.Bar
echo execute('amenu Top.&File')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
onoremenu 0 Top.&File.&Open<Tab>^O gg
onoremenu 10.20 Z.a <C-W>w
iunmenu Foo.Bar.Qux
execute "normal! gg$v"
emenu Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Foo.Bar.Qux', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300vnoremenu <silent> PopUp.Foo text <lt>x>
emenu Foo.Bar.Qux
vnoremenu <script> 3.4.5.6.7.8.9.1.2.3.4 Foo.Baz :let g:y = 2<CR>
snoremenu <script> Top.&File.&Open<Tab>^O :let g:x = 1<CR>
anoremenu icon=foo.png Foo.Ba&r <C-W>w
0menu 0 Foo.Baz "agP
echo execute('menu Foo.Bar.Qux')
echo S(menu_info('Top.A B', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu s ]Hidden.x
xnoremenu <silent> Top.&&Amp text <lt>x>
anoremenu <silent> 10.20 Foo.Baz <Nop>
snoremenu icon=foo.png PopUp.Foo ix<Esc>
echo S(menu_info('Foo', 'c'))
echo S(menu_get('Top.&File', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu i Top.A\ B
300noremenu! Foo.-1- <Cmd>let g:z = 3<CR>
0noremenu! <script> 5.5.5 Foo.Bar.Qux "agP
tmenu Top.x.y
7tmenu Foo.Baz tip two
nunmenu ]Hidden.x
execute "normal! j"
1,3emenu o Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Foo.Bar.Qux', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlnoremenu <special> 0 Top.&File.&Open<Tab>^O "agP
nnoremenu 0 Top.&File.&Open<Tab>^O gg
300onoremenu <silent> <script> Foo.Ba&r :let g:x = 1<CR>
echo execute('tmenu Nope')
echo execute('vmenu Top.A B')
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu disable Foo.Bar
menu 20 Top.&File.&Open<Tab>^O
cnoremenu icon=foo.png 10 Top.-sep- "agP
execute "normal! wvl"
emenu s Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('PopUp', 's'))
echo S(menu_get('Foo', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7noremenu icon=foo.png 1000 Z.b.c :let g:x = 1<CR>
iunmenu .x
0tlmenu 0 Foo.-1- :let g:x = 1<CR>
execute "normal! V"
emenu Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu <silent> <script> Top.-sep- <C-W>w
echo execute('imenu Top.A B')
emenu s Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu <script> ]Hidden.x gg
iunmenu Top.&File.&Save
300xnoremenu PopUp.Bar.Baz :let g:x = 1<CR>
menu! enable Top
snoremenu <special> 3.4.5.6.7.8.9.1.2.3.4 Top.A\ B <C-W>w
300xmenu Top.-sep- ihello<Esc>
echo S(menu_get('PopUp'))
echo execute('omenu Foo.Bar.Qux')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu icon=foo.png 0 Top.&File.&Open<Tab>^O <C-W>w
echo execute('nmenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300vmenu <special> 20.Top.A\ B <C-W>w
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu enable Top.&File.&Open<Tab>^O
0omenu <special> Top.x.y :let g:x = 1<CR>
echo S(menu_info('Foo.Bar.Qux', 's'))
echo execute('nmenu PopUp')
execute "normal! \<C-V>jl"
emenu o Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu enable Top.&File.&Save
vmenu enable Foo
xnoremenu <script> Top.-sep- :let g:y = 2<CR>
echo S(menu_info('Nope', 'i'))
echo S(menu_get('Top.x'))
echo S(menu_info('Foo.Bar.Qux', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300noremenu! <script> Foo.Bar.Qux <Nop>
0nnoremenu 20.PopUp.Bar.Baz <C-W>w
echo S(menu_get('Nope'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu 20 PopUp.Bar.Baz
imenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Top.x.y <Nop>
0vnoremenu <script> 3.4.5.6.7.8.9.1.2.3.4 Z.a gg
menutranslate Foo Fu
0menu! Top.&File.&Save ihello<Esc>
execute "normal! j"
emenu n Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('menu Foo')
execute "normal! V"
emenu o Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu disable Top.&File.&Open<Tab>^O
tmenu icon=foo.png 5.5.5 PopUp.Foo a tip
menu! disable Foo.Bar
nunmenu PopUp.Foo
300smenu 10 PopUp.Bar.Baz <Nop>
echo S(menu_get('Nope'))
echo execute('nmenu Foo.Bar')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlnoremenu PopUp.Foo "agP
vmenu enable Foo.Bar.Nope
inoremenu 1000 Top.&File.&Open<Tab>^O "agP
echo execute('smenu Top.x')
echo S(menu_get('Top.x'))
echo S(menu_get('Foo.Bar', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu disable Foo.Nope
execute "normal! \<C-V>jl"
emenu i Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('', 'n'))
echo S(menu_get('Top.&File', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu v PopUp.Bar.Baz
amenu enable Top.T<Tab>abc
300cnoremenu Z.a :let g:y = 2<CR>
nmenu disable Top.A\ B
echo S(menu_info('Top', 'x'))
execute "normal! \<C-V>jl"
2emenu n Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu <silent> 0 Foo.Baz :let g:x = 1<CR>
echo S(menu_info('Top.A B', 'c'))
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu <script> 10 Z.b.c text <lt>x>
nmenu enable ]Hidden.x
echo S(menu_get('', 'tl'))
echo S(menu_get('Z', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0xnoremenu Foo.Bar.Qux :let g:y = 2<CR>
7anoremenu <script> Top.x.y gg
menu enable .x
smenu icon=foo.png Top.-sep- ix<Esc>
tlnoremenu 1000 Top.x.y <Cmd>let g:z = 3<CR>
tmenu icon=foo.png 20.PopUp.Foo tip two
echo S(menu_info('Top.x', 'a'))
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu <silent> 0 Top.&File.&Save gg
omenu <special> 0 Z.a :let g:x = 1<CR>
menu disable PopUp.Bar.Baz
300tmenu icon=foo.png 1000 Top.&File.&Save tip two
echo execute('tmenu Foo.Bar.Qux')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
iunmenu Foo.Bar
7vmenu <silent> 10.20 Foo.Ba&r ix<Esc>
tlnoremenu <special> 0 ]Hidden.x text <lt>x>
300tlmenu Top.A\.B gg
7tmenu 3.4.5.6.7.8.9.1.2.3.4 Foo.Ba&r tip two
7cnoremenu 5.5.5 Foo.Baz <Nop>
echo execute('imenu Foo.Bar.Qux')
echo execute('imenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu enable Top.&File.&Save
emenu n ]Hidden.x
nmenu Foo.Bar
menu enable Top.&File.&Save
unmenu PopUp.Foo
echo S(menu_info('PopUp', 'tl'))
execute "normal! $"
emenu Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu <script> 0 Top.&&Amp "agP
execute "normal! wvl"
%emenu s Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 Top.&&Amp
nnoremenu 20.Z.b.c <Nop>
nmenu Top.&File.&Open<Tab>^O text <lt>x>
echo execute('nmenu Top.x')
execute "normal! V"
emenu o PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('PopUp', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! <silent> <script> 1000 Foo <Nop>
7tlnoremenu icon=foo.png Top.A\.B <C-W>w
omenu <silent> 10 PopUp.Bar.Baz gg
snoremenu 10 Top.&File.&Open<Tab>^O <C-W>w
xunmenu Top.&File.&Open<Tab>^O
execute "normal! wvl"
emenu s PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! gg$v"
emenu o PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7tlnoremenu <silent> Top.x.y :let g:x = 1<CR>
0tlnoremenu <silent> 20.Top.T<Tab>abc :let g:y = 2<CR>
menu disable Foo.Bar.Qux
execute "normal! \<C-V>jl"
2emenu o Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu <silent> <script> 1000 Top.&File.&Save a tip
cnoremenu <script> 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar.Qux :let g:x = 1<CR>
vmenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Top.T<Tab>abc <Nop>
menu enable Nope
aunmenu ]Hidden.x
nmenu <special> Foo.-1- text <lt>x>
echo execute('xmenu Foo.Bar')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! enable Top.&File.&Save
7vnoremenu icon=foo.png Foo.Bar.Qux :let g:y = 2<CR>
menu 0 Foo text <lt>x>
nunmenu Top.x.y
echo execute('vmenu Top.x')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cnoremenu icon=foo.png 0 Foo.Baz :let g:x = 1<CR>
amenu disable Top.T<Tab>abc
echo execute('smenu Top.&File')
echo S(menu_get('Foo.Bar'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu <special> 10 Top.T<Tab>abc tip two
300tlnoremenu <script> 10 Top.T<Tab>abc <C-W>w
menu disable Top.&File.&Open<Tab>^O
0noremenu! Top.&File.&Save <Cmd>let g:z = 3<CR>
unmenu Foo.Bar.Qux
emenu n Top.&&Amp
1,2emenu v Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! V"
emenu o Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7omenu <silent> <script> Z.a :let g:x = 1<CR>
amenu disable Z.a
emenu x PopUp.Foo
nnoremenu <silent> Top.-sep- gg
echo S(menu_info('Foo.Bar.Qux', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu enable .x
tlmenu 10.20 ]Hidden.x :let g:y = 2<CR>
imenu 1000 Top.x.y <Cmd>let g:z = 3<CR>
echo S(menu_get('Foo', 'tl'))
echo execute('menu Z')
echo S(menu_info('', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu enable Z.b.c
imenu <silent> Top.&File.&Open<Tab>^O <C-W>w
echo S(menu_get('Top'))
echo S(menu_info('Top', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu disable Foo.-1-
noremenu Top.-sep-
0imenu <script> 3.4.5.6.7.8.9.1.2.3.4 Foo.Ba&r <C-W>w
300vnoremenu Top.A\.B text <lt>x>
echo S(menu_get('Nope', 't'))
echo execute('tmenu Foo.Bar')
echo S(menu_get('Nope', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vunmenu Top.&&Amp
imenu <silent> <script> 5.5.5 Foo.Bar <Nop>
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu Foo.Bar <Nop>
menutranslate Bar B\ ar
nmenu PopUp.Foo
menutranslate clear
imenu 5.5.5 Top.T<Tab>abc <Nop>
echo execute('nmenu PopUp')
echo S(menu_get('Nope'))
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7noremenu <silent> Top.A\.B :let g:x = 1<CR>
amenu enable Foo.Bar.Nope
noremenu <special> PopUp.Foo "agP
imenu enable Foo
inoremenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 PopUp.Bar.Baz ix<Esc>
echo S(menu_get('Foo.Bar'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0cnoremenu <special> Foo.Ba&r ix<Esc>
echo execute('vmenu Top.&File')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0tlmenu icon=foo.png Z.a ix<Esc>
noremenu! icon=foo.png Foo.Bar.Qux text <lt>x>
7cmenu Foo.Bar.Qux <Nop>
7amenu Top.-sep- text <lt>x>
menutranslate Top.x y
1,2emenu n Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu Top.&File.&Open<Tab>^O
nnoremenu 20.Top.&File.&Open<Tab>^O :let g:y = 2<CR>
unmenu! Foo.Ba&r
imenu <silent> 10.20 Foo.Baz text <lt>x>
snoremenu <silent> 3.4.5.6.7.8.9.1.2.3.4 Top.A\.B ix<Esc>
echo S(menu_info('', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nunmenu Foo.Baz
0cmenu icon=foo.png Foo.Bar gg
echo S(menu_get('PopUp', 't'))
echo S(menu_info('Top', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu <silent> <script> 20.PopUp.Foo text <lt>x>
nmenu disable Top.&&Amp
amenu icon=foo.png 1000 Top.T<Tab>abc :let g:x = 1<CR>
menu! disable Foo.-1-
0smenu PopUp.Bar.Baz <Nop>
emenu Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
emenu Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300menu Foo.Ba&r <C-W>w
xmenu 3.4.5.6.7.8.9.1.2.3.4 Top.x.y :let g:x = 1<CR>
7noremenu <special> 10.20 Top.T<Tab>abc <C-W>w
xnoremenu icon=foo.png 20.Top.&&Amp text <lt>x>
0tlnoremenu <special> 1000 Foo.Baz <C-W>w
execute "normal! $"
1,3emenu n Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Nope', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu v Z.b.c
menu! <special> 5.5.5 PopUp.Foo gg
amenu disable Top.A\ B
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu Z.a ix<Esc>
execute "normal! wvl"
emenu c Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top.A B', '!'))
echo S(menu_get('Nope', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu <silent> <script> 10.20 Top.A\ B :let g:y = 2<CR>
7menu! icon=foo.png 0 Top.&File.&Open<Tab>^O "agP
nnoremenu <silent> <script> 10.20 Top.T<Tab>abc "agP
emenu Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! gg$v"
emenu Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu <silent> <script> 10.20 PopUp.Foo :let g:x = 1<CR>
0menu! 1000 Foo.Bar gg
xmenu icon=foo.png 10.20 Top.&File.&Save :let g:y = 2<CR>
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlmenu <special> 5.5.5 Top.&File.&Save gg
xmenu 3.4.5.6.7.8.9.1.2.3.4 Top.x.y "agP
300anoremenu icon=foo.png Foo.Bar.Qux <C-W>w
1,3emenu s Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('amenu Foo.Bar.Qux')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu Foo.Bar
cnoremenu icon=foo.png 20.Top.-sep- gg
7inoremenu Top.-sep- ihello<Esc>
7nmenu 3.4.5.6.7.8.9.1.2.3.4 Top.&File.&Open<Tab>^O :let g:y = 2<CR>
execute "normal! wvl"
1,2emenu o Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B'))
echo S(menu_info('Top.&File', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu 20 Foo.-1-
300vmenu <silent> <script> Foo.Bar <Nop>
nnoremenu <script> Foo.Ba&r ihello<Esc>
vmenu icon=foo.png Z.b.c ix<Esc>
echo execute('vmenu Foo')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0snoremenu Top.x.y <Cmd>let g:z = 3<CR>
echo S(menu_info('Z', 't'))
echo S(menu_info('Top.A B', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu t Top
300nmenu <silent> 3.4.5.6.7.8.9.1.2.3.4 Foo.Baz <Nop>
unmenu! Top.T<Tab>abc
7anoremenu icon=foo.png PopUp.Foo "agP
tlnoremenu 10.20 PopUp.Bar.Baz :let g:x = 1<CR>
xnoremenu 10.20 Top.x.y <Cmd>let g:z = 3<CR>
echo S(menu_get('Nope', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0cnoremenu Z.a ihello<Esc>
0vmenu <silent> <script> Z.b.c ix<Esc>
300noremenu! icon=foo.png Top.&File.&Open<Tab>^O <C-W>w
300onoremenu <silent> <script> 10 Foo.Bar <Cmd>let g:z = 3<CR>
unmenu Foo.Baz
echo S(menu_get('PopUp'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! disable *
xnoremenu Foo.Bar <Cmd>let g:z = 3<CR>
echo S(menu_get('Z', 't'))
echo S(menu_info('Top', ''))
echo S(menu_get('Z', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300tlmenu Top.A\ B :let g:x = 1<CR>
7nnoremenu <silent> Top.&File.&Open<Tab>^O gg
noremenu ]Hidden.x
imenu <script> 20.Top.A\ B :let g:x = 1<CR>
0xnoremenu Top.A\ B text <lt>x>
echo execute('omenu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu 3.4.5.6.7.8.9.1.2.3.4 Top.A\.B a tip
menu! <script> 10.20 Top.&File.&Save <Cmd>let g:z = 3<CR>
300vmenu 10.20 Top.T<Tab>abc ix<Esc>
nmenu 20 Foo.Bar
echo execute('imenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xunmenu *
cmenu <silent> <script> Foo.Bar.Qux <C-W>w
menu icon=foo.png 1000 Z.a :let g:y = 2<CR>
300inoremenu 1000 Top.A\.B ix<Esc>
snoremenu Top.&&Amp text <lt>x>
echo S(menu_get('Z', 'i'))
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xunmenu *
echo S(menu_info('', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300noremenu! <silent> <script> Foo :let g:y = 2<CR>
echo S(menu_info('Top.&File', 'tl'))
echo S(menu_info('Top.x', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! <special> Top.&File.&Open<Tab>^O "agP
0anoremenu Top.T<Tab>abc "agP
tlmenu 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar.Qux <C-W>w
menutranslate Bar B\ ar
tmenu <script> 20.Foo.Baz tip two
emenu i ]Hidden.x
echo S(menu_get('Foo.Bar', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7noremenu! <silent> <script> 0 Top.x.y text <lt>x>
xmenu 20.Foo.Bar <C-W>w
300nnoremenu <script> Foo.-1- :let g:y = 2<CR>
sunmenu Top.&File.&Save
anoremenu <script> 10 Top.-sep- "agP
echo S(menu_get('PopUp', ''))
execute "normal! \<C-V>jl"
1,2emenu Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu o Z.a
nnoremenu <silent> <script> 10.20 Top.&File.&Open<Tab>^O text <lt>x>
300vnoremenu Top.&&Amp gg
vmenu 5.5.5 Z.b.c ihello<Esc>
aunmenu Top.&&Amp
300xnoremenu <silent> Top.-sep- <Nop>
echo S(menu_info('Foo', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0snoremenu 10 Foo.Ba&r <C-W>w
cmenu <silent> PopUp.Foo :let g:x = 1<CR>
menu! disable *
cnoremenu 3.4.5.6.7.8.9.1.2.3.4 Top.x.y :let g:x = 1<CR>
echo execute('tlmenu Top')
echo S(menu_get('Foo.Bar.Qux'))
echo S(menu_info('Top.A B', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu x 
0snoremenu <script> PopUp.Foo :let g:x = 1<CR>
echo S(menu_get('', ''))
execute "normal! $"
2emenu n Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! wvl"
emenu Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu Foo.Baz
menutranslate Foo Fu
0vmenu 0 Foo.Bar.Qux "agP
unmenu! Foo.Bar.Qux
echo S(menu_get('Top.A B'))
echo execute('smenu Top')
execute "normal! V"
emenu Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu Z.b.c <C-W>w
xunmenu Top.&File.&Open<Tab>^O
xnoremenu <silent> <script> 0 Foo.Bar.Qux :let g:y = 2<CR>
echo S(menu_info('Foo', ''))
echo S(menu_info('Foo.Bar.Qux', 'n'))
echo S(menu_info('Foo', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300anoremenu <special> Foo.Bar.Qux ihello<Esc>
omenu <silent> <script> Top.x.y <Nop>
0tlnoremenu Top.x.y :let g:x = 1<CR>
echo execute('smenu Foo')
echo S(menu_info('Foo.Bar', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu Z.b.c
menu 20 Foo.-1-
menu! <special> Top.x.y <C-W>w
echo S(menu_info('Nope', 'a'))
echo S(menu_get('Foo.Bar', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300nmenu <special> Foo <C-W>w
menutranslate clear
inoremenu <silent> 10 ]Hidden.x :let g:x = 1<CR>
emenu s Top.A\ B
imenu <script> 10 ]Hidden.x text <lt>x>
tmenu icon=foo.png 10 Foo.Bar.Qux tip two
2emenu i Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 PopUp.Foo
amenu disable Foo.Bar.Nope
smenu 10.20 Top.A\.B :let g:x = 1<CR>
sunmenu Top.T<Tab>abc
snoremenu 10.20 Top.&File.&Open<Tab>^O <Cmd>let g:z = 3<CR>
echo S(menu_get('PopUp', 'v'))
execute "normal! wvl"
emenu Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! $"
1,3emenu PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu icon=foo.png 10.20 Z.a <C-W>w
amenu 20 Top.T<Tab>abc
unmenu Foo.Nope
tlunmenu ]Hidden.x
vmenu PopUp.Bar.Baz
anoremenu <silent> Foo.-1- <Cmd>let g:z = 3<CR>
emenu n Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('menu! Top.x')
echo execute('omenu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 
amenu 20 Z.a
nmenu disable Top
vmenu enable Top.A\ B
vunmenu PopUp.Bar.Baz
echo S(menu_info('PopUp', ''))
2emenu c Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! disable Foo.Bar.Nope
300vmenu 1000 Foo.Bar :let g:x = 1<CR>
xnoremenu <script> 1000 Foo.Bar.Qux <Cmd>let g:z = 3<CR>
echo S(menu_get('Top.A B'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0menu! Top.T<Tab>abc ihello<Esc>
echo S(menu_get('Foo', 'o'))
echo execute('smenu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu 0 Foo.-1- "agP
noremenu <special> Foo.Bar.Qux <Cmd>let g:z = 3<CR>
execute "normal! gg$v"
2emenu c Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo.Bar.Qux', ''))
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu disable Foo
0noremenu! <special> Top.&File.&Open<Tab>^O :let g:y = 2<CR>
tmenu PopUp.Bar.Baz a tip
menu Top.-sep-
0omenu Foo.Baz ix<Esc>
cmenu <silent> <script> ]Hidden.x text <lt>x>
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu <special> 5.5.5 Z.a <Cmd>let g:z = 3<CR>
emenu Nope
echo S(menu_info('Nope', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlnoremenu 10 Top.&File.&Save <C-W>w
aunmenu Foo
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu 20 Foo.Ba&r
0anoremenu icon=foo.png 0 Z.a <C-W>w
nmenu 20 Top.&File.&Save
7vnoremenu <silent> <script> 1000 Top.&&Amp :let g:y = 2<CR>
tlnoremenu 3.4.5.6.7.8.9.1.2.3.4 Top.x.y ihello<Esc>
echo S(menu_get('', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu <special> Top.A\ B tip two
7menu Top.&File.&Save <Nop>
0tlnoremenu 20.Top.T<Tab>abc <C-W>w
tlnoremenu icon=foo.png 5.5.5 Foo.-1- ix<Esc>
echo execute('amenu Foo.Bar.Qux')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0snoremenu <silent> <script> Top.A\ B :let g:x = 1<CR>
echo execute('omenu Top.x')
echo S(menu_get('Nope'))
echo S(menu_get('PopUp', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu 20.Top.&File.&Save ihello<Esc>
nmenu Foo.Bar.Nope
omenu icon=foo.png 20.Foo ix<Esc>
xnoremenu Top.-sep- <Nop>
nmenu enable Top
snoremenu <script> Foo.Ba&r ix<Esc>
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu *
7cnoremenu <silent> <script> 1000 Top.T<Tab>abc "agP
execute "normal! gg$v"
1,3emenu o Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cnoremenu <silent> <script> 10 Top.&File.&Open<Tab>^O ihello<Esc>
0anoremenu <silent> <script> Top.&File.&Open<Tab>^O :let g:x = 1<CR>
imenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Foo.Ba&r text <lt>x>
7tmenu icon=foo.png Top.&File.&Save a tip
menu! <silent> Z.b.c <Nop>
echo S(menu_info('Top.&File', 't'))
echo execute('xmenu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu icon=foo.png 10 PopUp.Bar.Baz :let g:x = 1<CR>
echo execute('smenu Foo.Bar')
echo S(menu_info('Foo.Bar.Qux', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7xnoremenu Top.A\.B ihello<Esc>
tlmenu <special> 20.Foo.-1- gg
7anoremenu <silent> Foo ix<Esc>
menu <silent> <script> 5.5.5 Foo.Baz <Nop>
onoremenu <special> Foo.Ba&r ix<Esc>
echo S(menu_info('Top.x', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu 20 Top
7tlnoremenu Z.a :let g:x = 1<CR>
300tmenu Top.&&Amp tip two
300cnoremenu <script> Top.x.y "agP
echo S(menu_info('Foo.Bar.Qux', 'tl'))
%emenu i Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu Foo.Nope
menu 20 Top.&File.&Open<Tab>^O
menutranslate &File &Fichier
xunmenu Nope
0noremenu <special> Top.-sep- ihello<Esc>
execute "normal! j"
emenu i Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B', 'c'))
echo S(menu_get('Top.A B', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7tmenu ]Hidden.x a tip
7imenu <silent> <script> 1000 Foo.Bar gg
tmenu <silent> 5.5.5 ]Hidden.x tip two
imenu disable Top
echo S(menu_get('Foo.Bar.Qux', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! <silent> 20.Foo "agP
amenu <special> 3.4.5.6.7.8.9.1.2.3.4 Top.x.y <Cmd>let g:z = 3<CR>
noremenu! <script> 1000 Top.T<Tab>abc gg
300tlmenu <special> 10.20 Top.-sep- "agP
7xnoremenu <special> Foo.Ba&r <Nop>
vnoremenu 1000 Top.A\ B "agP
execute "normal! $"
1,3emenu v Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vunmenu Top.T<Tab>abc
%emenu o Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top.A B', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 Foo
7menu Foo.Bar :let g:y = 2<CR>
noremenu Foo
nmenu *
300vmenu Foo.Bar ihello<Esc>
echo execute('tmenu Z')
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlnoremenu icon=foo.png 0 Top.&File.&Open<Tab>^O ihello<Esc>
noremenu 0 Foo.Baz ihello<Esc>
tlmenu <special> 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar ihello<Esc>
menu! 10.20 Top.x.y text <lt>x>
300vmenu icon=foo.png Top.A\.B "agP
nnoremenu 10.20 Top.T<Tab>abc <Cmd>let g:z = 3<CR>
1,3emenu Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
aunmenu Top.&File.&Open<Tab>^O
nmenu 20 Top.A\.B
nmenu Foo.Bar
aunmenu Foo
300anoremenu <special> PopUp.Foo gg
echo S(menu_get('Top.x', 'a'))
echo S(menu_get('Nope', 'v'))
1,2emenu o Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 Foo.Baz
300vnoremenu <script> Top.-sep- "agP
0smenu <silent> Z.a :let g:y = 2<CR>
iunmenu Foo.Baz
unmenu! Foo.Bar.Qux
execute "normal! V"
emenu o Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo.Bar.Qux', 'x'))
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu 20.Z.a <Nop>
7inoremenu <silent> PopUp.Bar.Baz ihello<Esc>
emenu 
anoremenu <special> 0 Foo <Nop>
echo S(menu_get('Foo.Bar.Qux', 't'))
echo execute('nmenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300vmenu <special> 5.5.5 Foo.Bar "agP
emenu o Foo.Baz
echo S(menu_info('Foo.Bar', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7vmenu Foo text <lt>x>
menu! disable Foo
menu enable Top.T<Tab>abc
nmenu PopUp.Foo
menu 20 Z.a
emenu o Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
emenu c Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.&File', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xunmenu *
ounmenu Foo
tmenu <script> Top.T<Tab>abc a tip
menu disable Top.&File.&Open<Tab>^O
execute "normal! V"
1,3emenu c Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! \<C-V>jl"
emenu o Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate clear
nmenu enable Foo.Bar.Qux
nmenu <script> 10 Top.T<Tab>abc "agP
0imenu <script> Top.&&Amp <Nop>
300anoremenu icon=foo.png 1000 Foo.Bar.Qux "agP
tlnoremenu 10.20 Top.T<Tab>abc <Cmd>let g:z = 3<CR>
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0tlmenu <special> Top.T<Tab>abc ihello<Esc>
tunmenu PopUp.Bar.Baz
7vmenu Top.&File.&Save text <lt>x>
execute "normal! wvl"
2emenu i PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu <script> 20.Z.a <Nop>
0vmenu 10 Top.T<Tab>abc "agP
7tlmenu <script> 1000 Foo :let g:x = 1<CR>
noremenu Top.&File.&Open<Tab>^O
menu disable .x
execute "normal! wvl"
emenu s Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! $"
emenu c Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu *
nmenu 20 Foo.Ba&r
echo S(menu_get('Foo', 'n'))
echo S(menu_get('Top', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu 10.20 Top.A\ B "agP
execute "normal! gg$v"
emenu c Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top.A B', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7anoremenu icon=foo.png Foo.Bar.Qux text <lt>x>
300cmenu Top.x.y :let g:x = 1<CR>
imenu <silent> 3.4.5.6.7.8.9.1.2.3.4 Top.x.y <C-W>w
tunmenu Top.&File.&Open<Tab>^O
echo execute('tlmenu ')
execute "normal! $"
%emenu Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu 10.20 Z.a :let g:y = 2<CR>
nmenu disable Top.T<Tab>abc
menu enable Top.A\.B
amenu 20 Top.&&Amp
amenu 20 Top.&&Amp
echo execute('imenu Top')
echo S(menu_get('Nope', 'tl'))
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
ounmenu Top
tlnoremenu <script> 20.Z.a :let g:x = 1<CR>
emenu x *
vmenu Z.a
imenu Top.A\ B ihello<Esc>
vunmenu Foo
execute "normal! \<C-V>jl"
emenu i Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0inoremenu Foo.Ba&r gg
menu! <script> Top.A\ B gg
menu PopUp.Foo
vmenu <silent> <script> 0 Z.b.c gg
amenu <silent> <script> 1000 Foo.Ba&r "agP
300xnoremenu <silent> 20.Foo.Baz ihello<Esc>
echo S(menu_get('Top.A B', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu disable Foo.Bar.Nope
snoremenu 3.4.5.6.7.8.9.1.2.3.4 Foo <Nop>
echo execute('omenu Top.&File')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! <special> Z.a gg
anoremenu 10 Foo.-1- gg
7noremenu <silent> <script> 0 Foo.Ba&r ihello<Esc>
300imenu <silent> 10.20 Top.A\ B <Cmd>let g:z = 3<CR>
echo execute('nmenu Top')
echo execute('menu Foo')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0noremenu! <script> 20.PopUp.Bar.Baz ix<Esc>
echo S(menu_get('Nope', 'a'))
echo S(menu_info('Top.x', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu Top.&&Amp
xnoremenu <script> 5.5.5 PopUp.Bar.Baz :let g:y = 2<CR>
smenu <script> 10 Foo.Ba&r "agP
echo execute('smenu Z')
echo execute('smenu Foo.Bar')
echo S(menu_info('Top.x', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cnoremenu <silent> <script> 10.20 PopUp.Bar.Baz text <lt>x>
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7imenu <silent> 0 Foo.-1- :let g:y = 2<CR>
menu *
vnoremenu <script> 20.Foo <Nop>
smenu Foo.-1- <Nop>
cmenu 1000 ]Hidden.x <Cmd>let g:z = 3<CR>
echo S(menu_get('Nope', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu .x
inoremenu 1000 Z.a :let g:x = 1<CR>
anoremenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Top.&File.&Open<Tab>^O ix<Esc>
snoremenu icon=foo.png ]Hidden.x <Nop>
smenu 10 Foo.Baz ix<Esc>
echo S(menu_get('Top.x'))
echo execute('cmenu PopUp')
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vunmenu Top.&&Amp
300xmenu ]Hidden.x text <lt>x>
menu! disable Z.b.c
emenu i Foo.-1-
echo S(menu_get('Foo.Bar.Qux', '!'))
echo execute('vmenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu Top.A\ B
noremenu! <script> PopUp.Bar.Baz <C-W>w
menu! Top.&&Amp
ounmenu Foo.Bar.Nope
cnoremenu <special> 1000 Top.&File.&Save text <lt>x>
execute "normal! \<C-V>jl"
1,3emenu c Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu <script> 1000 PopUp.Foo <Nop>
xnoremenu <special> 0 Top.&File.&Save ix<Esc>
300tmenu icon=foo.png Top.A\.B a tip
smenu 3.4.5.6.7.8.9.1.2.3.4 Foo ihello<Esc>
tmenu <silent> ]Hidden.x a tip
echo S(menu_get('Top'))
execute "normal! $"
emenu Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! wvl"
emenu v Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
iunmenu Top.A\ B
cmenu <script> 10 Top.&File.&Save :let g:x = 1<CR>
menu 20 Nope
cmenu icon=foo.png Foo.Baz ihello<Esc>
xnoremenu <special> 10 PopUp.Bar.Baz ix<Esc>
snoremenu <silent> Foo.Bar ix<Esc>
execute "normal! j"
1,2emenu s Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo.Bar.Qux', 'i'))
echo S(menu_get('Foo.Bar', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0xmenu <script> Top.-sep- gg
emenu o *
echo S(menu_get('Z'))
echo S(menu_get('Foo.Bar.Qux', 'n'))
echo S(menu_get('Foo.Bar'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! <silent> <script> Top.-sep- <Cmd>let g:z = 3<CR>
tlunmenu Foo.Nope
inoremenu 20.Top.T<Tab>abc "agP
nmenu 20 Foo.Ba&r
nmenu 20 Foo.-1-
menu! 0 Foo.-1- :let g:y = 2<CR>
echo S(menu_get('Foo.Bar', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu s PopUp.Bar.Baz
300noremenu <silent> Top.T<Tab>abc <Cmd>let g:z = 3<CR>
imenu disable Top.x.y
menutranslate Bar B\ ar
300inoremenu <silent> 5.5.5 Top.&File.&Save text <lt>x>
ounmenu PopUp.Bar.Baz
echo S(menu_get('Z', 'x'))
echo S(menu_info('Foo.Bar.Qux', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlmenu 1000 Foo.Bar.Qux text <lt>x>
menutranslate clear
echo execute('menu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300tlnoremenu <silent> <script> 20.PopUp.Bar.Baz ihello<Esc>
0snoremenu <silent> <script> 10.20 Foo.Ba&r ix<Esc>
menutranslate Foo Fu
execute "normal! $"
2emenu v Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('menu! PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0xmenu Foo.-1- <C-W>w
nnoremenu <script> Foo :let g:x = 1<CR>
amenu enable ]Hidden.x
tmenu <special> Top.x.y a tip
1,3emenu c Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300anoremenu Z.a <Cmd>let g:z = 3<CR>
noremenu 0 Foo.Bar.Qux ix<Esc>
cnoremenu <script> 1000 Z.a ix<Esc>
execute "normal! $"
emenu c Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu Foo.Bar.Qux
7xmenu Foo.Baz "agP
300nnoremenu 20.Foo.Baz <Cmd>let g:z = 3<CR>
snoremenu <silent> Top.A\ B ix<Esc>
amenu <special> 3.4.5.6.7.8.9.1.2.3.4 PopUp.Foo text <lt>x>
vnoremenu <special> Top.x.y :let g:x = 1<CR>
echo S(menu_get('Top.&File', 'tl'))
echo S(menu_get('Top', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Top.A\ B tip two
300omenu Z.a <Nop>
echo execute('menu! Nope')
execute "normal! $"
1,2emenu i Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
sunmenu .x
amenu .x
nmenu 10 Foo.Bar <Cmd>let g:z = 3<CR>
xmenu 20.Top.&&Amp :let g:x = 1<CR>
vnoremenu <special> Top.&File.&Open<Tab>^O :let g:y = 2<CR>
execute "normal! V"
1,2emenu c Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! gg$v"
emenu i Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('vmenu Top.&File')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu 10.20 Foo.Baz :let g:y = 2<CR>
300amenu <special> Top.&File.&Open<Tab>^O ix<Esc>
nnoremenu <special> 3.4.5.6.7.8.9.1.2.3.4 Top.&File.&Open<Tab>^O ihello<Esc>
echo execute('vmenu Foo')
echo execute('cmenu Foo')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300snoremenu PopUp.Bar.Baz "agP
imenu <special> 10 Z.a <C-W>w
imenu 20.Foo.Baz :let g:x = 1<CR>
0nmenu PopUp.Bar.Baz <Cmd>let g:z = 3<CR>
300nmenu <silent> <script> Foo.-1- text <lt>x>
echo execute('vmenu Top.A B')
echo S(menu_get('Nope', ''))
echo execute('nmenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu i Nope
menu <script> 10 PopUp.Foo :let g:x = 1<CR>
0cnoremenu 5.5.5 PopUp.Foo <Nop>
300tlnoremenu Z.b.c <Cmd>let g:z = 3<CR>
echo S(menu_get('Foo'))
echo S(menu_get('Top.A B', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu PopUp.Foo
nmenu icon=foo.png Foo :let g:x = 1<CR>
emenu x Foo.Ba&r
execute "normal! wvl"
emenu s Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu enable Z.b.c
7cmenu <special> PopUp.Foo gg
execute "normal! gg$v"
%emenu i Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo.Bar.Qux', ''))
echo S(menu_info('Foo', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu Foo
300menu! <silent> <script> Foo.Ba&r <Nop>
echo execute('tmenu Top.x')
echo S(menu_get('Top.A B'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300xmenu <special> Top.x.y <Nop>
nnoremenu ]Hidden.x <Nop>
0tlmenu <silent> Top.T<Tab>abc text <lt>x>
amenu Top.-sep- text <lt>x>
emenu v PopUp.Foo
snoremenu 1000 Top.T<Tab>abc ix<Esc>
echo S(menu_get('Z'))
echo S(menu_get('Nope', 's'))
execute "normal! V"
%emenu Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7vmenu <silent> <script> Foo.Ba&r <Cmd>let g:z = 3<CR>
menu <silent> <script> 5.5.5 ]Hidden.x :let g:x = 1<CR>
echo S(menu_get('Foo.Bar.Qux', 's'))
echo S(menu_get('Top.A B'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu <silent> <script> 10.20 PopUp.Bar.Baz tip two
menu! enable Top.A\ B
7inoremenu 10.20 Foo.Bar.Qux :let g:x = 1<CR>
nnoremenu 20.Foo <Nop>
vmenu <special> Top.A\ B :let g:x = 1<CR>
nmenu disable .x
echo S(menu_get('Foo'))
echo S(menu_get('Z', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu t Top.&File.&Save
7vnoremenu <silent> <script> Foo.Bar.Qux <Cmd>let g:z = 3<CR>
tlunmenu Top.&&Amp
menu Top.&&Amp text <lt>x>
inoremenu icon=foo.png 20.Foo.Ba&r :let g:y = 2<CR>
echo execute('tmenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
snoremenu Foo.Baz :let g:y = 2<CR>
cnoremenu 0 Foo.Bar ihello<Esc>
300amenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Top.-sep- ihello<Esc>
menu! <silent> Foo.Ba&r ix<Esc>
ounmenu Foo
echo S(menu_get('Top', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu icon=foo.png Top.T<Tab>abc gg
echo S(menu_get('Top.A B', 'x'))
echo S(menu_get('Z', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300noremenu! Foo.Bar <Cmd>let g:z = 3<CR>
anoremenu 20.Foo :let g:x = 1<CR>
7noremenu! Top.x.y gg
menu disable Foo.Ba&r
echo S(menu_get('Top.&File'))
echo S(menu_get('Top.x', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7snoremenu Foo.Bar.Qux gg
smenu 3.4.5.6.7.8.9.1.2.3.4 Foo.Ba&r ix<Esc>
emenu s .x
tlnoremenu <special> Top.-sep- gg
echo S(menu_info('Top.A B', 'v'))
execute "normal! wvl"
1,3emenu n Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! Top.&File.&Save
menu! <script> 3.4.5.6.7.8.9.1.2.3.4 Foo.Ba&r :let g:y = 2<CR>
300menu icon=foo.png 0 ]Hidden.x "agP
tlnoremenu icon=foo.png 5.5.5 Top.&File.&Open<Tab>^O <Cmd>let g:z = 3<CR>
menu! Top.T<Tab>abc ix<Esc>
execute "normal! $"
%emenu n Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Foo.Bar', '!'))
echo S(menu_get('Foo.Bar'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
onoremenu Foo.Baz <C-W>w
sunmenu Top.x.y
menu! icon=foo.png Foo gg
7inoremenu PopUp.Foo ix<Esc>
smenu <silent> <script> Foo <Nop>
smenu <script> 3.4.5.6.7.8.9.1.2.3.4 Top.-sep- :let g:x = 1<CR>
echo S(menu_info('Foo.Bar', 'tl'))
echo S(menu_get('PopUp', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu <silent> Foo.Ba&r :let g:x = 1<CR>
noremenu! 0 PopUp.Bar.Baz <C-W>w
cnoremenu <script> 1000 PopUp.Foo :let g:x = 1<CR>
echo S(menu_get('Foo'))
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0menu! PopUp.Bar.Baz "agP
7snoremenu Foo.Baz <Nop>
execute "normal! gg$v"
1,2emenu Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.x', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cunmenu Foo.-1-
xnoremenu icon=foo.png Foo.Baz :let g:x = 1<CR>
noremenu! <special> 5.5.5 Top.A\.B ihello<Esc>
echo execute('cmenu Nope')
echo S(menu_get('Top.x', ''))
echo S(menu_get('PopUp', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu <script> 5.5.5 Top.&File.&Open<Tab>^O text <lt>x>
tlunmenu Foo.Baz
emenu *
echo S(menu_info('Z', 't'))
echo S(menu_get('', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7vmenu Foo.Bar <C-W>w
0nnoremenu <special> Z.a "agP
300xnoremenu Foo.-1- :let g:x = 1<CR>
0vmenu icon=foo.png 0 Z.a :let g:y = 2<CR>
echo execute('xmenu Nope')
echo S(menu_get('Top.A B'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu Top.&File.&Open<Tab>^O
300cmenu <silent> <script> Foo.Bar.Qux <Cmd>let g:z = 3<CR>
echo execute('menu! Foo.Bar')
echo S(menu_get('Foo.Bar.Qux'))
echo S(menu_info('PopUp', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu enable Top.-sep-
7omenu <silent> 5.5.5 Top.A\.B text <lt>x>
0onoremenu <script> 10 Top.&File.&Save :let g:x = 1<CR>
nmenu <silent> 10.20 PopUp.Foo :let g:y = 2<CR>
snoremenu 0 Top.A\ B :let g:x = 1<CR>
aunmenu PopUp.Bar.Baz
execute "normal! j"
1,2emenu PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Z', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Top.-sep- ihello<Esc>
noremenu! <silent> Top.&File.&Save ix<Esc>
nnoremenu <script> 10 Foo <Nop>
noremenu! 0 Top.T<Tab>abc <Nop>
echo S(menu_get('Top.x', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0xmenu 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar.Qux <Nop>
7amenu 10.20 Top.A\.B :let g:y = 2<CR>
cmenu Foo.Bar <Nop>
menu 20 Top.x.y
imenu <silent> <script> 1000 PopUp.Bar.Baz <Cmd>let g:z = 3<CR>
inoremenu 0 Top.&File.&Save ix<Esc>
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7tlnoremenu <script> Foo.-1- ihello<Esc>
echo execute('menu! Z')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu o Foo
nmenu <silent> 10 Top.&File.&Open<Tab>^O ihello<Esc>
7nnoremenu <silent> PopUp.Foo :let g:y = 2<CR>
300nmenu <silent> Foo.Bar.Qux text <lt>x>
menu! 5.5.5 Foo.Bar.Qux :let g:x = 1<CR>
echo S(menu_get('Nope'))
emenu i Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu! *
imenu enable Foo.Baz
menu enable .x
7anoremenu <silent> <script> Top.&File.&Save :let g:y = 2<CR>
omenu icon=foo.png 20.Foo.Baz :let g:y = 2<CR>
echo S(menu_get('Foo', 'tl'))
echo S(menu_get('Foo.Bar', 'a'))
echo execute('menu! Z')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu i PopUp.Foo
echo S(menu_info('Z', 't'))
execute "normal! j"
emenu o Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Nope', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu enable Top
300vmenu <silent> Foo.-1- <Cmd>let g:z = 3<CR>
0smenu 5.5.5 ]Hidden.x :let g:x = 1<CR>
echo S(menu_get('Foo', 'n'))
echo S(menu_get('Nope', 't'))
echo execute('cmenu Z')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu Foo.Nope
nmenu disable Top.T<Tab>abc
300onoremenu Foo.Ba&r <Cmd>let g:z = 3<CR>
7smenu 3.4.5.6.7.8.9.1.2.3.4 Foo.Ba&r :let g:x = 1<CR>
execute "normal! \<C-V>jl"
2emenu o Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top', '!'))
echo S(menu_get('Nope'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate Bar B\ ar
execute "normal! \<C-V>jl"
emenu s Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! j"
emenu i Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu enable PopUp.Foo
vmenu enable Z.a
vnoremenu <silent> 3.4.5.6.7.8.9.1.2.3.4 Z.a <C-W>w
menutranslate x
execute "normal! $"
%emenu Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top'))
echo S(menu_get('PopUp', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu 1000 Top.T<Tab>abc "agP
omenu 5.5.5 Top.&&Amp ix<Esc>
execute "normal! V"
2emenu c PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! wvl"
emenu i Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300cmenu Z.b.c <Cmd>let g:z = 3<CR>
nunmenu .x
imenu disable Foo.Baz
emenu i Top
echo S(menu_get('Nope'))
echo S(menu_info('Foo.Bar', 'c'))
echo execute('smenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0inoremenu <script> 0 PopUp.Bar.Baz :let g:x = 1<CR>
nnoremenu icon=foo.png 0 Top.&File.&Open<Tab>^O text <lt>x>
300nmenu 10 Top.&File.&Open<Tab>^O :let g:x = 1<CR>
vnoremenu icon=foo.png 10.20 Foo.Bar ihello<Esc>
0imenu icon=foo.png Z.a "agP
echo execute('imenu Top.A B')
echo S(menu_get('Top.A B'))
execute "normal! \<C-V>jl"
emenu o Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0xnoremenu <special> 20.PopUp.Foo :let g:y = 2<CR>
noremenu Z.b.c
300nnoremenu <script> Top.A\ B ix<Esc>
cunmenu Foo.Nope
menu enable Foo.Baz
echo S(menu_info('Nope', 'o'))
echo S(menu_get('Foo.Bar', ''))
execute "normal! wvl"
emenu v PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu c Foo.Bar.Nope
execute "normal! \<C-V>jl"
emenu Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Z', ''))
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu t Foo.Ba&r
tlmenu icon=foo.png Top.A\ B ihello<Esc>
smenu <script> 0 PopUp.Bar.Baz ihello<Esc>
echo S(menu_get('Top.&File', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! <silent> <script> 10.20 Top.&File.&Save <C-W>w
vmenu <silent> <script> 20.Top.T<Tab>abc text <lt>x>
cnoremenu 10.20 ]Hidden.x <Nop>
echo S(menu_info('Top.x', '!'))
echo S(menu_get('Foo.Bar', 't'))
echo S(menu_get('Top.x', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu <special> 10 Top.&File.&Open<Tab>^O <C-W>w
nmenu icon=foo.png 5.5.5 ]Hidden.x <C-W>w
emenu c Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
2emenu i Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu Foo.Ba&r gg
vmenu 10.20 Top.&File.&Open<Tab>^O "agP
300onoremenu icon=foo.png Top.&&Amp <Cmd>let g:z = 3<CR>
echo S(menu_get('Foo.Bar.Qux', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu Foo.-1-
7amenu 20.Foo.Baz "agP
snoremenu <special> 10 ]Hidden.x text <lt>x>
amenu 20 Top.x.y
300menu <special> 1000 Foo.Bar <Cmd>let g:z = 3<CR>
noremenu 20.Top.A\.B :let g:x = 1<CR>
echo S(menu_get('Foo'))
echo S(menu_get('Top', 'v'))
echo S(menu_info('Top.x', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu <special> 10 Top.x.y :let g:x = 1<CR>
0imenu Foo.-1- <C-W>w
anoremenu Top.&&Amp <Cmd>let g:z = 3<CR>
7vmenu <silent> <script> Foo.Bar.Qux :let g:y = 2<CR>
echo S(menu_get('Nope', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu <silent> <script> 1000 Foo "agP
echo S(menu_get('PopUp', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300noremenu icon=foo.png ]Hidden.x <C-W>w
echo S(menu_info('Top', ''))
execute "normal! wvl"
1,2emenu s Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlnoremenu icon=foo.png 1000 PopUp.Bar.Baz <Cmd>let g:z = 3<CR>
amenu Foo.Bar.Nope
echo S(menu_get('Foo.Bar.Qux', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 Top.A\ B
300cnoremenu <special> Top.-sep- "agP
menu 20 Foo.Ba&r
echo S(menu_info('Top.x', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! <silent> 3.4.5.6.7.8.9.1.2.3.4 Top.T<Tab>abc text <lt>x>
0vmenu <special> Foo.Ba&r :let g:x = 1<CR>
imenu 0 Z.a <C-W>w
300tlmenu icon=foo.png Z.b.c ix<Esc>
echo S(menu_info('Foo', 'tl'))
echo execute('vmenu Top.x')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0nmenu <script> Top.T<Tab>abc gg
xmenu 1000 Top.A\.B :let g:y = 2<CR>
cnoremenu <special> Top.&&Amp gg
echo S(menu_get('', ''))
execute "normal! j"
emenu s Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu <special> 5.5.5 Top.x.y :let g:y = 2<CR>
imenu <script> 5.5.5 Z.a <Nop>
7nmenu <script> Foo.Ba&r <Nop>
amenu disable Top.T<Tab>abc
0omenu <special> 20.Foo.-1- text <lt>x>
echo S(menu_get('Foo.Bar.Qux', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu <special> 0 Foo.Bar.Qux <Cmd>let g:z = 3<CR>
0vnoremenu icon=foo.png 1000 PopUp.Bar.Baz :let g:x = 1<CR>
onoremenu <script> Foo.Baz ihello<Esc>
execute "normal! gg$v"
emenu Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! 10 Top.x.y :let g:x = 1<CR>
vmenu Z.a
ounmenu Foo.Bar.Qux
7tlnoremenu <script> Top.&File.&Save <Cmd>let g:z = 3<CR>
echo S(menu_get('PopUp', 'i'))
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7anoremenu <special> Foo.-1- <Nop>
0tlnoremenu 10 PopUp.Bar.Baz :let g:x = 1<CR>
7nmenu ]Hidden.x gg
echo execute('nmenu PopUp')
echo S(menu_info('Nope', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! PopUp.Bar.Baz text <lt>x>
execute "normal! V"
emenu v Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0noremenu Top.x.y gg
cmenu Foo.Bar ix<Esc>
menu! disable Foo
echo S(menu_get('Top.x'))
execute "normal! gg$v"
emenu Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('smenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu 5.5.5 Foo <C-W>w
menu! disable Top.&File.&Open<Tab>^O
2emenu Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! $"
2emenu Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu Foo.Bar.Qux
300vnoremenu <silent> <script> 10.20 Z.a ihello<Esc>
menu! 5.5.5 Foo ix<Esc>
7vmenu <script> Top.A\ B :let g:x = 1<CR>
0amenu <script> PopUp.Foo ix<Esc>
inoremenu 3.4.5.6.7.8.9.1.2.3.4 Foo ihello<Esc>
echo S(menu_info('Top.&File', 'c'))
execute "normal! $"
1,3emenu s Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('nmenu Foo.Bar.Qux')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300amenu <script> Foo.Bar.Qux "agP
xmenu <special> 5.5.5 Foo.Bar.Qux <Cmd>let g:z = 3<CR>
echo S(menu_get('Z'))
echo S(menu_get('Top.&File', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu Top.A\.B
iunmenu Top.-sep-
noremenu! <script> 10 Foo.Bar.Qux ihello<Esc>
echo execute('tmenu Foo.Bar.Qux')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! <special> 10 Top.T<Tab>abc <Cmd>let g:z = 3<CR>
tlnoremenu 0 Top.A\ B text <lt>x>
echo execute('tmenu Top')
execute "normal! \<C-V>jl"
emenu s Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! $"
emenu Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
ounmenu Foo
menu 20 Nope
emenu i Top.A\ B
onoremenu 1000 PopUp.Bar.Baz ihello<Esc>
noremenu! <special> 10 Foo.Bar.Qux "agP
echo S(menu_get('PopUp', 'a'))
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7xmenu PopUp.Foo "agP
nmenu icon=foo.png 5.5.5 Foo text <lt>x>
menu! 10.20 Foo.-1- <Nop>
vmenu enable Top.T<Tab>abc
300cmenu Foo.Bar.Qux :let g:x = 1<CR>
echo S(menu_get(''))
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0imenu <silent> <script> Top.-sep- <Nop>
echo execute('menu! ')
2emenu i Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu <special> Top.A\.B ix<Esc>
anoremenu <special> 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar <C-W>w
menutranslate Foo Fu
echo S(menu_info('', ''))
1,3emenu Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu 10 Top.x.y ihello<Esc>
7imenu 3.4.5.6.7.8.9.1.2.3.4 Foo.Ba&r :let g:x = 1<CR>
echo execute('amenu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 PopUp.Bar.Baz
snoremenu Top.&File.&Open<Tab>^O :let g:y = 2<CR>
snoremenu <silent> 20.Foo.Ba&r ihello<Esc>
noremenu <special> 3.4.5.6.7.8.9.1.2.3.4 Z.b.c "agP
inoremenu 20.Top.&File.&Open<Tab>^O ix<Esc>
echo S(menu_info('Foo', ''))
echo S(menu_get('Foo.Bar', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu <silent> 10 Foo.Baz ix<Esc>
300cnoremenu Top.x.y ix<Esc>
amenu Z.a
iunmenu Z.b.c
echo S(menu_info('Foo.Bar', 'x'))
echo execute('cmenu Z')
echo S(menu_get('Top.A B', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
iunmenu Foo.-1-
amenu enable Top.&&Amp
300amenu icon=foo.png Foo.Baz <Cmd>let g:z = 3<CR>
noremenu <silent> Foo.Bar text <lt>x>
emenu o Foo.Bar.Nope
0tlmenu <silent> Foo.Baz <Nop>
execute "normal! wvl"
emenu o Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Z', 't'))
emenu o PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 Foo.Bar
menu! 1000 Foo.Bar <C-W>w
nmenu <silent> 0 Foo.Bar.Qux <C-W>w
xmenu <special> 3.4.5.6.7.8.9.1.2.3.4 Foo.-1- :let g:y = 2<CR>
xnoremenu <silent> <script> Foo.Bar text <lt>x>
echo execute('omenu Top.&File')
echo S(menu_get('PopUp', 'i'))
execute "normal! $"
2emenu i Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300cmenu <script> Foo.Ba&r :let g:x = 1<CR>
0cmenu icon=foo.png Foo.Bar <Nop>
execute "normal! wvl"
1,3emenu i PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu 0 Top.-sep- "agP
7cnoremenu icon=foo.png Foo.Bar <Cmd>let g:z = 3<CR>
0xmenu Top.&File.&Save <C-W>w
execute "normal! j"
1,3emenu Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! V"
emenu Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Z', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tunmenu PopUp.Bar.Baz
0tlnoremenu <special> Top.&&Amp <Cmd>let g:z = 3<CR>
0tlmenu PopUp.Foo :let g:x = 1<CR>
vunmenu Foo.Bar.Qux
echo execute('tlmenu Top.A B')
echo execute('vmenu Top.&File')
execute "normal! V"
emenu Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
aunmenu Top.-sep-
7snoremenu Foo text <lt>x>
300xnoremenu <silent> <script> Foo ihello<Esc>
emenu t Z.b.c
onoremenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Foo gg
7menu! <special> Foo.Bar :let g:y = 2<CR>
echo S(menu_get('Foo', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! disable Foo.Bar.Qux
xnoremenu icon=foo.png 20.Z.b.c :let g:y = 2<CR>
300imenu Top.&File.&Open<Tab>^O gg
nnoremenu <special> 10 Foo.Ba&r gg
execute "normal! j"
emenu s PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu <script> 10 Foo.-1- "agP
imenu enable Foo.Bar
vmenu enable Z.a
echo S(menu_get('Foo.Bar.Qux', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu <silent> 0 Foo.-1- <C-W>w
imenu disable Foo
7vnoremenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Foo.Baz :let g:x = 1<CR>
vnoremenu <script> 10.20 Top.A\.B <Nop>
xnoremenu Z.a ix<Esc>
menu 0 Foo.Bar <Cmd>let g:z = 3<CR>
echo S(menu_get('Top'))
execute "normal! gg$v"
1,2emenu PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300xmenu <special> 10.20 Foo :let g:x = 1<CR>
echo S(menu_info('Z', 'i'))
echo S(menu_info('Top.x', '!'))
echo S(menu_info('Z', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7xmenu <special> 1000 Top.&File.&Open<Tab>^O ix<Esc>
noremenu <script> 10 Top.-sep- "agP
menu 10.20 Z.a ix<Esc>
emenu c Foo.-1-
nunmenu Z.a
%emenu i Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar <Nop>
vmenu 5.5.5 Top.&File.&Open<Tab>^O :let g:y = 2<CR>
unmenu! PopUp.Foo
echo S(menu_info('PopUp', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu icon=foo.png Top.T<Tab>abc ix<Esc>
emenu n Top.&File.&Save
echo S(menu_info('PopUp', ''))
echo S(menu_get('Foo.Bar.Qux'))
echo S(menu_get('Top', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu icon=foo.png 1000 PopUp.Foo <C-W>w
7tlmenu <special> Foo.Ba&r "agP
execute "normal! \<C-V>jl"
%emenu Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! $"
1,3emenu c Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xunmenu 
300vmenu <silent> <script> Foo.Baz ix<Esc>
echo S(menu_info('Nope', '!'))
echo execute('menu! Foo')
echo S(menu_get('Top', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu <script> 10 Top.&&Amp <Cmd>let g:z = 3<CR>
echo S(menu_get('Top.A B', 'i'))
execute "normal! $"
emenu o Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7inoremenu 10 Top.&File.&Save ihello<Esc>
tunmenu Top.T<Tab>abc
inoremenu Z.a gg
nmenu disable Foo.Bar.Nope
emenu o *
smenu PopUp.Foo gg
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300xnoremenu icon=foo.png 10.20 Z.b.c text <lt>x>
7noremenu! Top.&&Amp :let g:y = 2<CR>
inoremenu Top.A\ B :let g:y = 2<CR>
300cnoremenu 10.20 Z.b.c gg
0menu! Foo.Baz "agP
7onoremenu 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar "agP
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu Top.A\.B
echo S(menu_info('Top.A B', 'o'))
execute "normal! $"
emenu Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('nmenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cnoremenu 1000 Foo.Baz <Cmd>let g:z = 3<CR>
0menu! icon=foo.png PopUp.Bar.Baz gg
xmenu <silent> <script> 10.20 Top.x.y <C-W>w
snoremenu <silent> 1000 Top.T<Tab>abc :let g:y = 2<CR>
anoremenu Top.&File.&Open<Tab>^O <Nop>
300omenu icon=foo.png 10.20 Foo ihello<Esc>
echo S(menu_get('Top', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300noremenu <silent> Z.a :let g:x = 1<CR>
omenu <silent> 20.Foo gg
noremenu! icon=foo.png PopUp.Bar.Baz <Nop>
tlunmenu Top.x.y
7amenu Top.T<Tab>abc text <lt>x>
vmenu enable Top.&File.&Save
echo execute('cmenu Foo')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7noremenu Foo.-1- ihello<Esc>
amenu Top
cnoremenu Top.&&Amp ihello<Esc>
cnoremenu 0 Top.T<Tab>abc :let g:y = 2<CR>
tunmenu Foo.Baz
echo execute('cmenu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0cnoremenu <silent> Top.&File.&Save gg
cnoremenu <script> 20.Top.&File.&Save :let g:x = 1<CR>
7onoremenu <silent> 10.20 Top.A\.B text <lt>x>
emenu t Top.A\.B
300inoremenu 0 Foo.Bar.Qux "agP
xnoremenu 10.20 Foo.-1- <C-W>w
echo S(menu_get('Z'))
echo S(menu_get('', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
onoremenu <script> 10.20 Top.A\ B ihello<Esc>
echo S(menu_info('Foo.Bar', 'c'))
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0menu! <script> 5.5.5 Foo.-1- "agP
vmenu enable Top.-sep-
7onoremenu <special> Top.A\ B ihello<Esc>
tmenu 10 Top.&File.&Save tip two
menu disable Nope
xnoremenu Top.&File.&Open<Tab>^O ihello<Esc>
echo S(menu_info('Foo.Bar', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu Foo.Bar
300nmenu <script> Foo.-1- <C-W>w
smenu Top.T<Tab>abc <Nop>
300cmenu <script> ]Hidden.x :let g:y = 2<CR>
amenu <silent> 10.20 Top.&File.&Save ihello<Esc>
execute "normal! wvl"
emenu c Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0xnoremenu Top.x.y ix<Esc>
amenu 5.5.5 PopUp.Bar.Baz :let g:x = 1<CR>
execute "normal! gg$v"
%emenu PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu enable Top.T<Tab>abc
xnoremenu <script> Top.&&Amp "agP
iunmenu Z.b.c
echo S(menu_get('Top.&File', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cunmenu Top.A\.B
7vnoremenu <special> Foo.Ba&r :let g:y = 2<CR>
snoremenu Foo.Baz <Cmd>let g:z = 3<CR>
aunmenu Foo
7omenu Z.b.c <C-W>w
imenu icon=foo.png 20.]Hidden.x <Nop>
echo S(menu_get('Z'))
echo S(menu_info('', 't'))
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7menu! Foo.Bar.Qux gg
execute "normal! \<C-V>jl"
1,2emenu v Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top.A B', '!'))
echo S(menu_info('Top.x', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0tlnoremenu <silent> 1000 Top.&&Amp ix<Esc>
cnoremenu <silent> Top.&File.&Open<Tab>^O <C-W>w
snoremenu <silent> <script> 5.5.5 Foo.Bar.Qux ix<Esc>
tmenu icon=foo.png Top.-sep- tip two
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu <special> 3.4.5.6.7.8.9.1.2.3.4 PopUp.Foo ihello<Esc>
emenu i Foo.Ba&r
0noremenu! <silent> Top.&File.&Open<Tab>^O :let g:x = 1<CR>
noremenu! icon=foo.png 1000 Top.A\.B gg
snoremenu <script> 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar <Nop>
execute "normal! \<C-V>jl"
1,3emenu c Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo.Bar'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300menu 10 Foo.Bar.Qux ix<Esc>
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu <silent> 3.4.5.6.7.8.9.1.2.3.4 PopUp.Bar.Baz gg
amenu <silent> <script> 5.5.5 Top.A\.B <Nop>
echo S(menu_get('', 'o'))
echo S(menu_get('Top', '!'))
execute "normal! gg$v"
%emenu c Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu <script> 10 Foo :let g:y = 2<CR>
smenu 20.Foo.-1- <Cmd>let g:z = 3<CR>
echo S(menu_get('', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu <silent> <script> 0 Top.T<Tab>abc "agP
emenu x Foo.-1-
echo execute('imenu Foo')
echo S(menu_info('Foo', 's'))
echo S(menu_get('Top', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7tlmenu Foo.-1- ix<Esc>
nunmenu Z.a
cmenu <script> 10 Top.&File.&Open<Tab>^O :let g:y = 2<CR>
menu enable *
execute "normal! $"
emenu PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Z', ''))
echo execute('imenu Z')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7cnoremenu Top.T<Tab>abc <Nop>
tlnoremenu <special> Foo.Bar.Qux text <lt>x>
tunmenu Foo.Bar.Qux
execute "normal! gg$v"
emenu c Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top', 'o'))
execute "normal! j"
2emenu s Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu 20 Foo.Bar.Nope
menu! icon=foo.png PopUp.Foo text <lt>x>
menu icon=foo.png 0 Foo.Ba&r :let g:x = 1<CR>
vunmenu Foo.-1-
7anoremenu icon=foo.png Foo gg
vmenu Z.a <Nop>
echo S(menu_get('Nope', '!'))
execute "normal! gg$v"
%emenu s Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300anoremenu <special> Top.-sep- <Nop>
echo execute('xmenu Nope')
echo S(menu_info('Top.x', 'i'))
echo S(menu_get('Top.&File', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
aunmenu Top.&File.&Open<Tab>^O
onoremenu <silent> 10.20 Top.A\.B :let g:x = 1<CR>
omenu <silent> <script> Top.&&Amp <Nop>
0imenu <special> 20.Top.&File.&Save <C-W>w
7noremenu! 5.5.5 Foo.Baz ix<Esc>
0cnoremenu icon=foo.png PopUp.Bar.Baz <Cmd>let g:z = 3<CR>
echo S(menu_get('Foo.Bar', '!'))
echo S(menu_info('Foo.Bar.Qux', 'x'))
execute "normal! gg$v"
emenu s Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0vmenu Z.b.c text <lt>x>
execute "normal! j"
emenu Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu disable ]Hidden.x
nunmenu Top.-sep-
cnoremenu 5.5.5 Z.b.c text <lt>x>
echo S(menu_get('Foo.Bar'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7nnoremenu <silent> <script> Top.x.y <C-W>w
menu Foo.Bar.Nope
0xmenu 1000 Top.A\.B gg
vmenu 10 Z.a "agP
noremenu! <silent> 10.20 Foo.Bar gg
300smenu icon=foo.png Foo.-1- text <lt>x>
echo execute('vmenu Foo.Bar.Qux')
execute "normal! \<C-V>jl"
1,3emenu s Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cnoremenu <silent> 10.20 Foo.Bar.Qux ix<Esc>
nmenu 20 Z.a
noremenu <script> 10 Foo.Bar.Qux "agP
anoremenu 10 Foo.Bar ix<Esc>
300tmenu Top.x.y tip two
vmenu Z.b.c
echo S(menu_info('Top.&File', 'i'))
echo S(menu_get('Foo.Bar.Qux', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 10 Foo.Baz text <lt>x>
0xmenu <script> Foo.-1- <Nop>
noremenu! 5.5.5 Z.a <C-W>w
noremenu! <special> 20.Top.A\ B <Nop>
execute "normal! wvl"
emenu Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get(''))
echo S(menu_get('Z', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu <script> 10 Foo <C-W>w
onoremenu 0 Top.x.y <C-W>w
onoremenu <script> 10.20 ]Hidden.x ihello<Esc>
300menu! <script> PopUp.Foo gg
imenu <special> Top.&File.&Save <Nop>
emenu v .x
echo S(menu_info('PopUp', ''))
2emenu s Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.x', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vunmenu Foo
nmenu 20 Foo.Bar
echo S(menu_get('Top.A B', 'tl'))
echo S(menu_get('Foo.Bar', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20.Z.a <C-W>w
anoremenu <silent> <script> 1000 Top.A\.B text <lt>x>
echo S(menu_info('Foo.Bar', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0tlmenu Foo.Bar.Qux gg
emenu s 
0imenu <silent> 20.Z.b.c gg
amenu 20 Z.b.c
vmenu Top.A\ B
echo S(menu_info('Top.x', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0xmenu icon=foo.png 5.5.5 Z.a gg
7menu! Top.A\ B <Cmd>let g:z = 3<CR>
amenu disable Top.A\.B
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu <special> Top.A\ B gg
tlmenu 10.20 Foo.Bar.Qux ix<Esc>
emenu c Foo.Bar
menu! disable Top.-sep-
menu! disable Foo.Nope
xmenu 3.4.5.6.7.8.9.1.2.3.4 PopUp.Bar.Baz gg
echo S(menu_get('Foo'))
echo S(menu_get('Top.x'))
execute "normal! \<C-V>jl"
emenu c Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu <special> 10 Top.A\.B ihello<Esc>
nunmenu Top.A\ B
smenu Foo.Bar.Qux ihello<Esc>
300snoremenu <script> 20.PopUp.Foo <Cmd>let g:z = 3<CR>
noremenu! <special> Top.-sep- :let g:x = 1<CR>
execute "normal! j"
emenu c Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top'))
echo S(menu_get('Nope'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
snoremenu icon=foo.png Z.a <Nop>
ounmenu Top.A\.B
cunmenu Top.-sep-
menu! icon=foo.png 20.Top.A\ B text <lt>x>
7cnoremenu 0 Foo.Bar.Qux :let g:y = 2<CR>
emenu o Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
1,3emenu Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu 10.20 Foo ix<Esc>
echo execute('tmenu Foo.Bar.Qux')
echo S(menu_get('Foo.Bar'))
echo S(menu_info('Foo', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu n Top.x.y
execute "normal! $"
%emenu i Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! disable Foo.Bar.Nope
noremenu Top.x.y :let g:y = 2<CR>
nnoremenu <script> 5.5.5 ]Hidden.x gg
echo S(menu_get('Nope', '!'))
echo S(menu_info('Foo', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu n Top.T<Tab>abc
iunmenu Foo.Ba&r
cnoremenu <silent> 0 Top.x.y :let g:y = 2<CR>
echo S(menu_get('Foo.Bar'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu 20.Foo.Baz :let g:y = 2<CR>
execute "normal! \<C-V>jl"
%emenu i Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('PopUp'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu icon=foo.png 20.Top.A\ B <Nop>
300xmenu <script> Top.A\.B <C-W>w
xmenu 3.4.5.6.7.8.9.1.2.3.4 PopUp.Foo ihello<Esc>
menu icon=foo.png 10.20 Top.A\.B <Cmd>let g:z = 3<CR>
menutranslate Bar B\ ar
menutranslate Foo Fu
execute "normal! wvl"
emenu s Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top', '!'))
execute "normal! wvl"
2emenu v PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu disable Top.T<Tab>abc
echo execute('menu Nope')
execute "normal! V"
emenu s Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu c Top.&File.&Open<Tab>^O
smenu Foo :let g:x = 1<CR>
nnoremenu icon=foo.png Top.-sep- gg
execute "normal! $"
emenu Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300xmenu Foo.Baz ix<Esc>
omenu <script> 3.4.5.6.7.8.9.1.2.3.4 Top.A\.B :let g:x = 1<CR>
7amenu 5.5.5 ]Hidden.x text <lt>x>
echo S(menu_get('Foo.Bar.Qux', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu <special> Top.T<Tab>abc ix<Esc>
imenu enable Foo.Bar.Nope
cmenu <special> Top.x.y ihello<Esc>
echo S(menu_get('Top.&File', 'x'))
echo S(menu_get('Top.x'))
echo execute('xmenu Foo.Bar')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7nmenu 5.5.5 Z.a gg
7inoremenu <script> PopUp.Bar.Baz ihello<Esc>
300inoremenu 5.5.5 Top.&&Amp <C-W>w
echo S(menu_get('Top'))
echo S(menu_get('Top', 'n'))
echo S(menu_get('Nope', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300vmenu <silent> <script> 10 PopUp.Bar.Baz :let g:x = 1<CR>
execute "normal! V"
1,3emenu i Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu Z.a
menu! Z.a <Nop>
7tmenu <silent> <script> 10.20 Top.x.y a tip
7vnoremenu Top.&File.&Open<Tab>^O <Nop>
echo S(menu_info('Top.x', 'n'))
echo S(menu_info('Top.&File', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
ounmenu Top.-sep-
onoremenu <special> 10.20 Top.&File.&Open<Tab>^O <Cmd>let g:z = 3<CR>
0cmenu 20.Top.-sep- :let g:y = 2<CR>
aunmenu Foo.Bar
menu 20 .x
execute "normal! $"
emenu o Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Z', 'a'))
echo execute('amenu Top.x')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7omenu <script> Foo <Nop>
unmenu! Z.b.c
0vnoremenu 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar <Cmd>let g:z = 3<CR>
emenu x *
0noremenu! <silent> Foo.-1- gg
7nmenu ]Hidden.x :let g:x = 1<CR>
echo S(menu_get('Top', 'v'))
echo S(menu_get('PopUp', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300vnoremenu <silent> Top.-sep- ix<Esc>
echo S(menu_get('Top.&File'))
execute "normal! \<C-V>jl"
1,3emenu n Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu <special> 10.20 PopUp.Bar.Baz gg
noremenu Nope
7smenu <silent> Z.a "agP
nmenu icon=foo.png Top.&File.&Open<Tab>^O <Nop>
amenu <special> 0 Top.A\.B gg
300inoremenu <silent> <script> 10 Top.&File.&Save text <lt>x>
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7tlmenu <special> Top.A\ B text <lt>x>
amenu enable PopUp.Bar.Baz
tlunmenu Z.b.c
echo S(menu_get('Z', 'a'))
echo S(menu_get('Nope', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu <silent> <script> PopUp.Foo <Nop>
menu! Foo.Baz
tlnoremenu <silent> <script> 5.5.5 Top.x.y ihello<Esc>
300xmenu icon=foo.png PopUp.Bar.Baz ix<Esc>
echo execute('menu! Foo.Bar')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu <silent> <script> PopUp.Bar.Baz ihello<Esc>
vnoremenu <silent> 10.20 Foo.Baz :let g:y = 2<CR>
xnoremenu <script> 10.20 Top.T<Tab>abc ix<Esc>
noremenu! 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar text <lt>x>
echo S(menu_get('Nope', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300tlnoremenu <special> 20.Top.x.y <Cmd>let g:z = 3<CR>
imenu 20.Foo.-1- "agP
300nmenu <script> 5.5.5 Z.a ix<Esc>
noremenu! Top.&File.&Open<Tab>^O ix<Esc>
0inoremenu <silent> <script> Foo.Bar.Qux :let g:x = 1<CR>
execute "normal! $"
emenu c Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo.Bar.Qux', ''))
echo S(menu_get('Top', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cunmenu Foo.Baz
menu! disable Top.&File.&Open<Tab>^O
2emenu n Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu <script> 10 Z.a "agP
0nmenu <silent> <script> Foo.Baz text <lt>x>
vmenu disable Foo.Bar
amenu icon=foo.png Top.x.y "agP
menu enable Top.&File.&Open<Tab>^O
echo execute('cmenu Foo.Bar')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu Z.a
tunmenu Top.T<Tab>abc
nmenu 20 Foo.Nope
sunmenu Foo.Nope
echo execute('omenu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0anoremenu <silent> Top.-sep- gg
amenu 20 Z.b.c
anoremenu <silent> <script> Z.a <C-W>w
7snoremenu icon=foo.png Foo text <lt>x>
echo S(menu_get('Top.x'))
emenu n Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300vmenu Top.-sep- :let g:y = 2<CR>
7tlnoremenu Z.a :let g:x = 1<CR>
0smenu <special> Top.&&Amp "agP
nmenu 20.Top.&File.&Open<Tab>^O <Nop>
echo S(menu_get('Top.&File', 's'))
echo S(menu_info('Foo', 's'))
echo S(menu_get('Top.&File'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu disable Top.&File.&Open<Tab>^O
0noremenu Foo.Baz <Cmd>let g:z = 3<CR>
nnoremenu <silent> 10.20 Top.A\.B :let g:x = 1<CR>
menu! disable Foo.Nope
echo S(menu_get('Foo'))
echo S(menu_info('PopUp', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu icon=foo.png Top.&&Amp <Cmd>let g:z = 3<CR>
tmenu Foo.Baz a tip
anoremenu 0 PopUp.Bar.Baz "agP
ounmenu Top
0omenu icon=foo.png Top.&File.&Open<Tab>^O <C-W>w
300cnoremenu icon=foo.png Z.a ix<Esc>
echo S(menu_info('Foo.Bar.Qux', 'i'))
1,3emenu Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cnoremenu <script> 10.20 Top.&File.&Open<Tab>^O gg
amenu <silent> 10 Z.a <C-W>w
echo S(menu_get('Foo.Bar.Qux', ''))
echo execute('menu Z')
echo S(menu_get('Foo', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlnoremenu 0 Top.&&Amp ix<Esc>
tunmenu Foo.Ba&r
xmenu 10 Top.A\.B <Cmd>let g:z = 3<CR>
7tmenu 20.Top.&File.&Save tip two
cnoremenu Top.&File.&Open<Tab>^O :let g:y = 2<CR>
echo S(menu_get('Z', 'v'))
execute "normal! j"
2emenu Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu <script> 10.20 Foo.Bar.Qux :let g:x = 1<CR>
noremenu 5.5.5 Z.b.c text <lt>x>
tlunmenu Z.a
menutranslate clear
echo S(menu_get('Nope'))
echo S(menu_info('Top.A B', 'o'))
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu <special> 5.5.5 ]Hidden.x :let g:x = 1<CR>
echo S(menu_info('Top', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu <special> 10 ]Hidden.x :let g:y = 2<CR>
300onoremenu Foo.Baz :let g:y = 2<CR>
nmenu disable *
onoremenu 20.Top.&File.&Save text <lt>x>
echo execute('imenu PopUp')
echo execute('imenu Top')
execute "normal! j"
1,3emenu o Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300xmenu Top.A\ B "agP
300noremenu <silent> <script> 5.5.5 Foo.-1- ix<Esc>
300cmenu icon=foo.png Foo.Bar.Qux <Cmd>let g:z = 3<CR>
tmenu <silent> <script> 0 Foo.Baz tip two
0cmenu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Top.A\ B "agP
execute "normal! \<C-V>jl"
emenu i Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('PopUp', 'a'))
echo execute('xmenu Top.&File')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
snoremenu <silent> <script> 0 Foo.Ba&r :let g:x = 1<CR>
0omenu <silent> PopUp.Foo "agP
imenu disable Top.&File.&Open<Tab>^O
noremenu! icon=foo.png 10.20 Foo.Bar.Qux gg
0noremenu <silent> <script> Top.-sep- "agP
execute "normal! gg$v"
%emenu c Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu <silent> Top.&File.&Save :let g:x = 1<CR>
menutranslate Bar B\ ar
0xmenu Foo.-1- <Nop>
7onoremenu <script> Top.&File.&Save text <lt>x>
cunmenu Foo.Bar.Nope
execute "normal! $"
1,3emenu n Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top.x', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu Foo.Bar
execute "normal! V"
%emenu o Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! <silent> 1000 PopUp.Foo :let g:y = 2<CR>
300smenu <script> 10.20 Z.a <C-W>w
300nnoremenu 1000 Foo.Bar :let g:y = 2<CR>
imenu enable Foo.Baz
7nmenu 10.20 Foo.Bar <C-W>w
echo S(menu_get('Nope', 'v'))
emenu n Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu enable Foo.-1-
vnoremenu 10.20 Foo.-1- "agP
emenu PopUp.Foo
tmenu Top.-sep-
execute "normal! gg$v"
1,3emenu n PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlmenu <silent> Z.a <Nop>
menu 20 *
imenu enable ]Hidden.x
300tlmenu Z.a text <lt>x>
xnoremenu <silent> 20.Foo.Bar.Qux <Cmd>let g:z = 3<CR>
cmenu <silent> <script> 10 Foo.-1- <Nop>
echo execute('imenu Top.&File')
execute "normal! V"
emenu Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu Nope
smenu icon=foo.png 5.5.5 Top.&File.&Save :let g:y = 2<CR>
nmenu disable Top.x.y
tlnoremenu <silent> <script> PopUp.Bar.Baz "agP
emenu n Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Nope', ''))
emenu i Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu c PopUp.Bar.Baz
nunmenu Foo.-1-
echo execute('tmenu Z')
echo S(menu_get('Top.x', '!'))
echo S(menu_get('Foo.Bar.Qux', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu enable Foo
execute "normal! V"
emenu i Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300xnoremenu <silent> PopUp.Foo "agP
noremenu! <silent> 20.Top.T<Tab>abc ix<Esc>
7xnoremenu Top.x.y <C-W>w
inoremenu <silent> <script> 10 Top.T<Tab>abc ihello<Esc>
vmenu <special> 20.Top.&File.&Save :let g:y = 2<CR>
echo execute('imenu Foo.Bar.Qux')
echo S(menu_get('PopUp'))
echo execute('cmenu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu 5.5.5 PopUp.Foo ix<Esc>
vnoremenu <special> 0 Foo.Bar.Qux "agP
iunmenu Top.x.y
cmenu <script> 10.20 Top.x.y text <lt>x>
echo S(menu_info('Top.&File', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu Top.&&Amp <Nop>
onoremenu 20.Top.&&Amp gg
menu <silent> 3.4.5.6.7.8.9.1.2.3.4 Top.T<Tab>abc "agP
menu enable PopUp.Bar.Baz
7amenu <silent> <script> Top.T<Tab>abc text <lt>x>
echo S(menu_get('Nope', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu icon=foo.png 1000 PopUp.Foo <C-W>w
ounmenu Top.x.y
echo execute('menu Top.x')
echo execute('amenu Top.&File')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu <special> 10 Foo.Baz ihello<Esc>
cunmenu Foo
menu! 10 Top.&File.&Save <Nop>
7xnoremenu 1000 PopUp.Foo :let g:x = 1<CR>
imenu Foo.Bar :let g:y = 2<CR>
xunmenu *
echo S(menu_get('', 'i'))
execute "normal! $"
2emenu i Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top.&File', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
ounmenu Z.a
echo S(menu_info('Top.&File', 'i'))
echo S(menu_get('Top.A B'))
echo S(menu_get('Foo', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300tmenu Foo.Bar.Qux tip two
menu <silent> Top.A\.B text <lt>x>
menutranslate x
execute "normal! j"
1,3emenu s Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlmenu Top.&&Amp ix<Esc>
300amenu <silent> <script> Z.b.c "agP
snoremenu <special> Foo.-1- <Nop>
300vnoremenu <silent> <script> 0 Foo.-1- :let g:y = 2<CR>
300nmenu PopUp.Bar.Baz "agP
menu! 10 ]Hidden.x :let g:y = 2<CR>
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu <silent> <script> 20.Foo.-1- <C-W>w
300onoremenu 5.5.5 PopUp.Foo ihello<Esc>
execute "normal! wvl"
2emenu s Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('tlmenu Top.x')
echo S(menu_info('Top.x', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xnoremenu icon=foo.png Foo.Bar.Qux <C-W>w
0noremenu! <silent> Foo text <lt>x>
menu! enable Top.&File.&Save
emenu i Foo.Baz
echo S(menu_get('Top.x', 'x'))
execute "normal! \<C-V>jl"
%emenu n Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300anoremenu Top.A\ B ix<Esc>
xnoremenu <silent> <script> 20.Foo <Nop>
echo S(menu_get('Foo.Bar'))
execute "normal! \<C-V>jl"
%emenu n Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('PopUp', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu icon=foo.png 0 ]Hidden.x <C-W>w
7menu Top.&File.&Save ix<Esc>
emenu s Z.a
nnoremenu <silent> Foo.Baz gg
300cmenu icon=foo.png Foo.Bar :let g:y = 2<CR>
echo S(menu_info('Foo.Bar.Qux', 'c'))
echo S(menu_get('Foo.Bar', 'tl'))
execute "normal! wvl"
2emenu Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu <script> 5.5.5 Foo.-1- "agP
inoremenu 1000 Foo ihello<Esc>
execute "normal! V"
emenu i Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7cmenu Foo text <lt>x>
echo S(menu_get('PopUp', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7nmenu Foo.Ba&r gg
anoremenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Top.A\ B <Cmd>let g:z = 3<CR>
7imenu <special> ]Hidden.x ix<Esc>
omenu 0 Top.x.y gg
vunmenu Foo.Ba&r
cnoremenu <silent> <script> PopUp.Bar.Baz :let g:x = 1<CR>
echo execute('vmenu PopUp')
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0menu <special> 10.20 Foo <Cmd>let g:z = 3<CR>
tunmenu Top
execute "normal! \<C-V>jl"
emenu i Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu icon=foo.png Foo.Baz :let g:x = 1<CR>
echo execute('amenu ')
execute "normal! wvl"
emenu c Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
ounmenu Foo.Ba&r
vunmenu PopUp.Bar.Baz
noremenu Top.-sep- <Nop>
vmenu icon=foo.png 5.5.5 Top.T<Tab>abc <Nop>
echo execute('vmenu Top.&File')
execute "normal! $"
%emenu Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top.&File', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0vnoremenu 10.20 Foo.Bar.Qux "agP
nmenu disable Top.A\ B
7imenu <silent> Foo.Bar <C-W>w
menu <silent> <script> 0 Top.T<Tab>abc ihello<Esc>
0omenu Foo.-1- text <lt>x>
7noremenu! icon=foo.png Foo.Bar.Qux :let g:x = 1<CR>
echo execute('imenu Top.x')
echo S(menu_get('Nope', '!'))
1,2emenu Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu 3.4.5.6.7.8.9.1.2.3.4 Z.b.c <Cmd>let g:z = 3<CR>
menu! disable Foo.Bar.Qux
0vnoremenu icon=foo.png Top.&File.&Open<Tab>^O ihello<Esc>
echo S(menu_get('Top.&File'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7cmenu <script> ]Hidden.x text <lt>x>
menu! disable Foo.Nope
7menu! Z.a <Cmd>let g:z = 3<CR>
sunmenu Top.T<Tab>abc
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu 0 Foo.Bar.Qux tip two
emenu s PopUp.Foo
iunmenu PopUp.Foo
300omenu Top.&File.&Save <C-W>w
execute "normal! $"
emenu i Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.&File', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! 10.20 Foo <C-W>w
xnoremenu 1000 Foo gg
7onoremenu <silent> 10 Z.b.c <C-W>w
echo S(menu_get('Foo', 'x'))
execute "normal! gg$v"
2emenu v PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu Foo.Bar.Nope
xmenu 3.4.5.6.7.8.9.1.2.3.4 PopUp.Bar.Baz <Cmd>let g:z = 3<CR>
onoremenu <silent> 10.20 Foo.Baz <Nop>
execute "normal! wvl"
emenu Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0vmenu <script> 10.20 Top.T<Tab>abc <C-W>w
300inoremenu 0 Foo.Baz <Nop>
300menu Top.A\ B :let g:x = 1<CR>
echo S(menu_get('Nope'))
emenu Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('vmenu Top.&File')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
snoremenu icon=foo.png 1000 Top.A\ B gg
echo S(menu_get('', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate x
echo execute('tlmenu PopUp')
execute "normal! \<C-V>jl"
2emenu v Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7snoremenu icon=foo.png Foo.Baz ihello<Esc>
echo S(menu_get('Foo.Bar.Qux', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu enable PopUp.Bar.Baz
300noremenu! Top.&&Amp :let g:y = 2<CR>
tlnoremenu icon=foo.png PopUp.Foo :let g:x = 1<CR>
echo S(menu_get('PopUp', ''))
echo S(menu_info('PopUp', 'i'))
execute "normal! j"
1,2emenu Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu Top.-sep- <Cmd>let g:z = 3<CR>
smenu 1000 Top.A\ B "agP
7noremenu! <special> Top.&&Amp "agP
menu Z.b.c
nmenu icon=foo.png 20.Foo.Ba&r <C-W>w
7nmenu Top.A\ B <Cmd>let g:z = 3<CR>
echo S(menu_info('Top.&File', 'i'))
echo S(menu_get('Z', 'c'))
execute "normal! wvl"
2emenu s Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu disable Top.A\ B
noremenu <silent> <script> 20.Top.T<Tab>abc gg
7nnoremenu <silent> 5.5.5 PopUp.Foo <Nop>
inoremenu <script> Z.a text <lt>x>
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
ounmenu PopUp.Bar.Baz
sunmenu PopUp.Foo
unmenu! Z.b.c
nnoremenu 20.Top.A\.B <Nop>
echo S(menu_get('Nope', 'a'))
echo execute('vmenu Foo')
echo execute('imenu Foo.Bar.Qux')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0menu <script> Z.b.c :let g:y = 2<CR>
unmenu! Top.&File.&Open<Tab>^O
anoremenu <special> 5.5.5 PopUp.Foo :let g:x = 1<CR>
execute "normal! V"
2emenu c Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! $"
1,3emenu n Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0cnoremenu Z.a "agP
0imenu <silent> <script> Z.a ix<Esc>
echo S(menu_get(''))
execute "normal! \<C-V>jl"
emenu s Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu <special> 10 Top.A\.B :let g:y = 2<CR>
nunmenu Foo.Bar.Nope
nunmenu Foo
echo S(menu_get('Top'))
echo S(menu_get('Top', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! Foo.Bar.Nope
nmenu icon=foo.png 0 Top.-sep- gg
vmenu disable Foo.Ba&r
7nnoremenu <script> 10 Foo.-1- gg
noremenu! icon=foo.png Top.&File.&Save "agP
echo S(menu_get('PopUp', 'v'))
%emenu c Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('xmenu Top.A B')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0menu! PopUp.Bar.Baz <C-W>w
emenu c Top.&File.&Open<Tab>^O
0menu! Top.&File.&Save ihello<Esc>
300xmenu 5.5.5 Top.A\ B :let g:x = 1<CR>
300snoremenu <silent> <script> Z.a <Nop>
noremenu! <silent> 3.4.5.6.7.8.9.1.2.3.4 Top.A\.B ihello<Esc>
echo S(menu_info('Foo', 'o'))
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu c Foo.Bar.Qux
menu! disable Nope
menu! PopUp.Foo :let g:y = 2<CR>
imenu <special> 5.5.5 Foo.Bar <Cmd>let g:z = 3<CR>
iunmenu Top
300menu! <script> PopUp.Bar.Baz <Cmd>let g:z = 3<CR>
echo S(menu_get('PopUp', 'x'))
echo S(menu_get('Top.&File', 'n'))
execute "normal! V"
emenu v Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu <script> Z.a ihello<Esc>
300omenu icon=foo.png Top.&File.&Save text <lt>x>
7noremenu! 5.5.5 PopUp.Bar.Baz "agP
echo execute('menu Foo.Bar.Qux')
echo S(menu_get('Top', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300tmenu 0 PopUp.Bar.Baz a tip
300imenu 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar :let g:x = 1<CR>
imenu Z.a <Cmd>let g:z = 3<CR>
smenu <script> 0 Top.&&Amp "agP
omenu <silent> <script> Foo.-1- ihello<Esc>
echo S(menu_get('Foo', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu Top.&File.&Open<Tab>^O <Nop>
snoremenu <script> 10.20 Foo ihello<Esc>
menu Top.x.y
xmenu <silent> 20.Top.T<Tab>abc :let g:y = 2<CR>
echo S(menu_get('Z', 'tl'))
echo execute('imenu PopUp')
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu 3.4.5.6.7.8.9.1.2.3.4 Foo text <lt>x>
menu! <silent> <script> 0 ]Hidden.x ix<Esc>
tlnoremenu 20.]Hidden.x text <lt>x>
tmenu Foo
nnoremenu Foo.Bar text <lt>x>
menu! enable PopUp.Bar.Baz
execute "normal! $"
1,3emenu i Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate Bar B\ ar
execute "normal! \<C-V>jl"
emenu Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('PopUp', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu v Z.b.c
anoremenu <special> 5.5.5 Top.T<Tab>abc text <lt>x>
7menu Top.-sep- "agP
7amenu 10 Top.A\.B text <lt>x>
smenu <special> Top.A\.B :let g:x = 1<CR>
execute "normal! V"
1,2emenu v Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('PopUp', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7xmenu Foo.-1- text <lt>x>
emenu s Top.x.y
smenu <script> 10 Top.T<Tab>abc ihello<Esc>
amenu <script> 0 Foo.Ba&r ihello<Esc>
7smenu PopUp.Bar.Baz ix<Esc>
echo S(menu_info('', ''))
echo S(menu_info('Top.A B', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu Foo.-1-
cunmenu ]Hidden.x
xmenu 1000 Top.&File.&Save text <lt>x>
execute "normal! gg$v"
emenu c Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! V"
%emenu s Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! gg$v"
emenu v Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! <silent> Top.A\.B :let g:y = 2<CR>
xmenu <silent> 0 Foo.-1- gg
execute "normal! $"
2emenu c Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! gg$v"
emenu Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top.A B', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu <script> 10.20 Z.a gg
cnoremenu 0 Top.&&Amp ihello<Esc>
echo S(menu_get('Nope', 'a'))
echo S(menu_get('Z', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7omenu Z.a gg
300onoremenu Top.A\.B :let g:y = 2<CR>
ounmenu Foo.Ba&r
menu 20 ]Hidden.x
tmenu Foo.Ba&r
omenu Top.A\ B <C-W>w
emenu o Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300menu! icon=foo.png 10 Z.b.c :let g:y = 2<CR>
300snoremenu <special> 0 Foo.-1- ix<Esc>
menutranslate &File &Fichier
amenu 20 Top.&&Amp
execute "normal! gg$v"
1,2emenu o Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('PopUp', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
iunmenu Top.A\ B
xmenu 5.5.5 Top.&&Amp :let g:x = 1<CR>
echo execute('vmenu Top')
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300smenu Top.T<Tab>abc ix<Esc>
nmenu disable Foo.Ba&r
emenu s Z.b.c
emenu v Top.&File.&Open<Tab>^O
anoremenu <special> 0 Top.&File.&Save text <lt>x>
xnoremenu icon=foo.png 1000 Foo.Bar.Qux :let g:y = 2<CR>
echo S(menu_get('Nope', 'a'))
echo S(menu_get('Z'))
execute "normal! j"
%emenu v Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300omenu icon=foo.png Top.T<Tab>abc :let g:y = 2<CR>
noremenu 10 Foo "agP
menu icon=foo.png PopUp.Foo :let g:y = 2<CR>
noremenu 3.4.5.6.7.8.9.1.2.3.4 PopUp.Foo text <lt>x>
execute "normal! $"
1,3emenu Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu 20.Top.x.y :let g:y = 2<CR>
execute "normal! V"
2emenu c Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top', 'v'))
execute "normal! gg$v"
emenu c Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300onoremenu <script> Foo.-1- <Nop>
0menu! icon=foo.png 0 Top.-sep- ihello<Esc>
menu <silent> 5.5.5 Top.&File.&Open<Tab>^O <C-W>w
echo S(menu_info('Nope', 'a'))
echo S(menu_get('Foo.Bar', '!'))
execute "normal! $"
emenu n Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300amenu <silent> 10.20 PopUp.Bar.Baz <Cmd>let g:z = 3<CR>
aunmenu Foo.Bar.Qux
menu! 
nmenu enable PopUp.Foo
cunmenu Nope
300tlmenu icon=foo.png Foo <Nop>
echo execute('imenu Foo')
echo S(menu_get('Top.x', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300amenu Foo.Bar ix<Esc>
noremenu! <silent> <script> Top.-sep- <Nop>
menu! 5.5.5 PopUp.Bar.Baz :let g:y = 2<CR>
tunmenu Foo
execute "normal! $"
emenu Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('menu! Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu 10.20 Top.&&Amp :let g:x = 1<CR>
xunmenu Top.&&Amp
menu enable PopUp.Bar.Baz
0noremenu <silent> <script> Foo.Bar ihello<Esc>
echo S(menu_get('', 'c'))
echo S(menu_info('Nope', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu <script> Foo.Bar :let g:x = 1<CR>
emenu i Top.&File.&Open<Tab>^O
execute "normal! gg$v"
%emenu s Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Nope', 'a'))
echo S(menu_get('Foo.Bar', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu v Top.x.y
echo execute('nmenu Foo')
echo execute('amenu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu <silent> <script> Z.a text <lt>x>
nnoremenu 5.5.5 Foo.Bar.Qux ix<Esc>
7snoremenu <silent> Foo.Ba&r "agP
nunmenu Top.&&Amp
menutranslate Foo Fu
smenu icon=foo.png 5.5.5 Z.b.c <Nop>
echo S(menu_get('Nope', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu icon=foo.png 10.20 PopUp.Foo <C-W>w
unmenu! Top.&&Amp
ounmenu ]Hidden.x
echo execute('menu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu <silent> <script> 0 Z.b.c text <lt>x>
emenu n Top.A\ B
xnoremenu Foo.Bar text <lt>x>
300xmenu <special> ]Hidden.x ihello<Esc>
echo S(menu_get('Foo.Bar.Qux', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
sunmenu Foo
execute "normal! $"
%emenu v PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! enable .x
tmenu Z.b.c tip two
cmenu <script> 1000 Foo.-1- <Nop>
echo S(menu_get('Foo.Bar', 't'))
execute "normal! gg$v"
emenu o Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('cmenu Top.x')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu icon=foo.png 20.Top.A\ B "agP
snoremenu 20.Z.a ihello<Esc>
emenu c Foo.Baz
echo S(menu_info('Nope', 'c'))
echo S(menu_get('Nope', 'o'))
echo execute('amenu PopUp')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300nmenu 10.20 Top.x.y <C-W>w
amenu 5.5.5 Top.T<Tab>abc <C-W>w
tmenu Top.&File.&Save
smenu <script> 20.Foo.Ba&r <Cmd>let g:z = 3<CR>
xunmenu PopUp.Bar.Baz
300snoremenu <script> Foo.Bar :let g:x = 1<CR>
echo S(menu_info('', 'tl'))
execute "normal! j"
emenu s Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu Top.A\ B "agP
7xnoremenu icon=foo.png 1000 Top.-sep- gg
cmenu 0 Foo.Baz "agP
echo S(menu_info('Top', 'i'))
echo S(menu_info('Top', 'i'))
execute "normal! wvl"
emenu o Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu 
xmenu 5.5.5 PopUp.Foo ihello<Esc>
anoremenu 20.Top.A\.B <Nop>
nmenu disable Top.T<Tab>abc
%emenu c Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! \<C-V>jl"
emenu i Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
emenu o Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu disable *
tlmenu <script> PopUp.Bar.Baz ihello<Esc>
omenu <script> 5.5.5 PopUp.Bar.Baz gg
iunmenu Foo.Bar.Qux
echo S(menu_get('Top.&File'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu 0 Top.x.y <C-W>w
7menu 1000 Top.x.y <Nop>
tlmenu <special> 10.20 Top.&File.&Save <C-W>w
noremenu Foo.-1- text <lt>x>
tlunmenu Top.T<Tab>abc
menu <special> 20.Foo.Bar "agP
execute "normal! \<C-V>jl"
emenu i Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu 20 PopUp.Foo
vmenu Foo.-1-
cnoremenu 10 PopUp.Bar.Baz ix<Esc>
tlmenu <special> 10 Z.b.c <Nop>
0imenu Top.x.y gg
7cnoremenu ]Hidden.x <C-W>w
echo S(menu_get('Z', 'a'))
echo S(menu_get('Foo'))
echo S(menu_get('Foo.Bar', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu disable .x
vunmenu Top.&&Amp
300menu <special> 10 Z.b.c gg
tmenu 1000 Top.&&Amp tip two
echo S(menu_get('Foo.Bar'))
echo S(menu_info('Top.x', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlmenu <silent> <script> Top.A\.B <Nop>
onoremenu <script> 1000 Foo.Baz text <lt>x>
menu 20 Foo.-1-
echo S(menu_get('PopUp', 'c'))
echo S(menu_get('Foo.Bar', 't'))
echo S(menu_info('Foo.Bar', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu <silent> Foo.Ba&r <C-W>w
tlmenu Top.-sep- <Cmd>let g:z = 3<CR>
tunmenu Top.T<Tab>abc
7vnoremenu <silent> Top.-sep- ihello<Esc>
300anoremenu <silent> <script> 10.20 Top.A\.B "agP
nmenu 20 Top.x.y
execute "normal! wvl"
2emenu o Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.x', ''))
execute "normal! V"
1,3emenu v Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu icon=foo.png 10 Top.A\.B text <lt>x>
echo S(menu_info('', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu Foo.Bar.Qux
snoremenu <silent> 3.4.5.6.7.8.9.1.2.3.4 Top.&File.&Save ihello<Esc>
anoremenu Foo ihello<Esc>
menu 20 Top.A\ B
echo S(menu_info('Foo.Bar', 'c'))
echo S(menu_info('Top.&File', 'i'))
echo S(menu_info('Top.A B', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu v Top
anoremenu <silent> 1000 Top.&&Amp <Cmd>let g:z = 3<CR>
nmenu icon=foo.png 5.5.5 Foo <C-W>w
echo execute('omenu Top.&File')
echo S(menu_get('Z'))
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu disable Top.A\ B
imenu <script> 10 ]Hidden.x <Nop>
300inoremenu Z.a <Cmd>let g:z = 3<CR>
300menu! 10.20 Foo.Bar.Qux ihello<Esc>
vmenu disable Foo.Nope
echo S(menu_info('Foo.Bar.Qux', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7snoremenu <silent> <script> 5.5.5 Top.&File.&Open<Tab>^O ix<Esc>
execute "normal! \<C-V>jl"
emenu v Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.&File'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7nmenu <silent> Foo.Bar.Qux gg
xunmenu Foo.-1-
echo S(menu_get('Foo', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu 20 Foo.Bar.Qux
nmenu enable Foo.Bar.Qux
emenu i Top.A\ B
anoremenu icon=foo.png 0 Top.A\ B "agP
0vmenu 5.5.5 ]Hidden.x gg
echo S(menu_info('Top.&File', 'c'))
echo S(menu_get('Foo.Bar.Qux'))
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu enable PopUp.Foo
tunmenu Foo.-1-
7omenu 10.20 Foo.Ba&r <C-W>w
echo S(menu_get('Top', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! disable *
menu! enable Top
emenu s Top.x.y
execute "normal! wvl"
1,2emenu s Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo.Bar'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu disable Top
menu! enable Top.&File.&Save
nnoremenu <silent> 3.4.5.6.7.8.9.1.2.3.4 Top.&File.&Save ix<Esc>
unmenu Top.A\ B
emenu o Top
unmenu! Z.b.c
echo S(menu_info('Top', 's'))
echo S(menu_get('Foo.Bar.Qux', 'c'))
echo S(menu_get('Foo.Bar.Qux'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu <script> Z.b.c "agP
7anoremenu icon=foo.png 10.20 Foo.Baz <Nop>
0noremenu! icon=foo.png Top.x.y <Nop>
300anoremenu <special> 20.Top.&&Amp ix<Esc>
echo S(menu_get('Top', 'a'))
echo S(menu_get('Foo', ''))
echo S(menu_info('Foo', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlmenu <script> 3.4.5.6.7.8.9.1.2.3.4 Top.A\.B :let g:x = 1<CR>
echo execute('vmenu Top.&File')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7noremenu icon=foo.png Top.A\.B gg
menu disable Top.T<Tab>abc
echo S(menu_get('Foo.Bar'))
echo S(menu_get('PopUp'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu s Z.b.c
inoremenu <silent> <script> 5.5.5 PopUp.Bar.Baz gg
unmenu .x
inoremenu <script> 10 Top.&&Amp <Nop>
0noremenu Foo.Bar.Qux <Nop>
cmenu icon=foo.png Foo.Baz gg
echo S(menu_get('Foo.Bar', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu 5.5.5 Z.b.c <Nop>
0onoremenu 5.5.5 Z.b.c ihello<Esc>
imenu 10 Foo :let g:x = 1<CR>
cunmenu Foo
7nmenu Top.-sep- :let g:y = 2<CR>
menu! 20.Z.a ihello<Esc>
emenu i Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menutranslate
cnoremenu <silent> 3.4.5.6.7.8.9.1.2.3.4 Foo.Baz :let g:y = 2<CR>
echo S(menu_info('Top.x', 'i'))
echo execute('nmenu Top.x')
echo S(menu_info('Foo.Bar.Qux', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 Nope
300tlnoremenu icon=foo.png Top.&&Amp :let g:x = 1<CR>
vmenu disable Top.x.y
menu Z.b.c
smenu Foo.Bar "agP
echo S(menu_get('', 't'))
emenu Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('PopUp', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu Top.A\.B
inoremenu <silent> Top.&File.&Save <Cmd>let g:z = 3<CR>
ounmenu PopUp.Bar.Baz
7tmenu Foo.-1- a tip
0amenu Foo.-1- text <lt>x>
echo S(menu_get('PopUp', ''))
echo S(menu_info('Nope', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
smenu 10.20 PopUp.Bar.Baz <Nop>
menu disable Foo.Ba&r
0tlmenu 5.5.5 ]Hidden.x ihello<Esc>
execute "normal! $"
1,2emenu n Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
aunmenu Top.&&Amp
nmenu icon=foo.png 1000 Foo.-1- ix<Esc>
smenu <silent> <script> 5.5.5 Top.T<Tab>abc ix<Esc>
execute "normal! gg$v"
2emenu i PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
iunmenu Z.b.c
0omenu Top.A\.B ihello<Esc>
nunmenu Top.x.y
xmenu <script> Top.-sep- <Cmd>let g:z = 3<CR>
menutranslate Top.x y
menu enable Top.A\ B
echo execute('tlmenu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu <special> Top.T<Tab>abc <Nop>
echo execute('vmenu Top.x')
echo S(menu_info('Top.x', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7tlmenu <script> PopUp.Foo :let g:y = 2<CR>
tmenu PopUp.Foo tip two
anoremenu <silent> 10.20 Z.b.c "agP
7vmenu <special> 1000 Top.A\ B text <lt>x>
echo S(menu_get('Foo.Bar.Qux'))
echo execute('smenu Top.&File')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu <script> 3.4.5.6.7.8.9.1.2.3.4 Foo.Ba&r <C-W>w
0tlmenu <script> Top.-sep- :let g:x = 1<CR>
noremenu! icon=foo.png Foo.Bar.Qux "agP
noremenu 1000 Z.a text <lt>x>
echo S(menu_get('Top.&File'))
execute "normal! \<C-V>jl"
2emenu o Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 PopUp.Bar.Baz
menu! disable Foo.Nope
emenu Foo.Bar.Qux
omenu Top.-sep- ihello<Esc>
7vnoremenu Top.A\.B ihello<Esc>
xmenu icon=foo.png ]Hidden.x :let g:x = 1<CR>
echo S(menu_get('Foo.Bar.Qux', ''))
echo execute('imenu PopUp')
echo S(menu_get('Top.x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu <silent> 10.20 ]Hidden.x :let g:x = 1<CR>
nmenu disable Foo
xunmenu PopUp.Foo
vmenu <special> 10.20 Foo.Bar.Qux text <lt>x>
execute "normal! j"
emenu s Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('cmenu Foo.Bar')
echo execute('menu! Z')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7vnoremenu <silent> 10 Top.T<Tab>abc <Cmd>let g:z = 3<CR>
menu! disable Foo.Bar
cmenu icon=foo.png 20.Top.-sep- ihello<Esc>
tmenu <special> 5.5.5 Top.-sep- tip two
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7onoremenu <silent> 3.4.5.6.7.8.9.1.2.3.4 Top.-sep- ihello<Esc>
300inoremenu 0 Top.&&Amp gg
echo S(menu_info('Top.A B', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu 1000 Top.x.y <Cmd>let g:z = 3<CR>
echo S(menu_get('Foo', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300xnoremenu icon=foo.png Top.&File.&Open<Tab>^O gg
nmenu disable Foo
echo S(menu_get('Top.&File'))
echo S(menu_info('', 's'))
echo S(menu_info('', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu c Z.a
300nmenu <special> 0 Top.&&Amp <Cmd>let g:z = 3<CR>
7omenu Foo.Baz <C-W>w
tlnoremenu icon=foo.png 0 Top.A\.B <Cmd>let g:z = 3<CR>
cnoremenu <special> Foo.Bar text <lt>x>
menu! <silent> <script> 0 Top.-sep- text <lt>x>
echo S(menu_info('Z', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7menu! <script> 10.20 Z.a <Nop>
tlmenu <silent> PopUp.Bar.Baz :let g:y = 2<CR>
echo execute('cmenu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300vnoremenu <silent> <script> 10 Top.&&Amp gg
300noremenu! 10.20 Top.T<Tab>abc <C-W>w
0menu! icon=foo.png 20.Top.&File.&Open<Tab>^O :let g:y = 2<CR>
emenu t Top.&&Amp
echo S(menu_get('Nope', 'x'))
echo S(menu_get('', 'v'))
execute "normal! gg$v"
1,2emenu n Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
iunmenu Z.b.c
vunmenu Top.&File.&Save
emenu x Top.&&Amp
noremenu! Foo :let g:y = 2<CR>
anoremenu <silent> Top.&File.&Open<Tab>^O "agP
echo S(menu_info('Z', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu disable Z.a
noremenu! 1000 Foo.-1- <Nop>
nnoremenu <silent> 5.5.5 Top.&&Amp text <lt>x>
amenu disable *
7smenu <silent> Foo <Nop>
echo S(menu_get('Z'))
echo S(menu_get('Top.A B'))
echo S(menu_get('Foo', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
inoremenu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Z.b.c :let g:y = 2<CR>
emenu x Top.x.y
0amenu icon=foo.png ]Hidden.x ix<Esc>
7smenu <special> Foo.-1- text <lt>x>
300smenu <silent> Foo.Bar.Qux <Nop>
echo S(menu_get('Foo.Bar', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu Z.a
menu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Top.x.y <Cmd>let g:z = 3<CR>
echo S(menu_get('Top.A B', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu disable Top
0inoremenu <silent> <script> Top.x.y gg
echo execute('tmenu ')
execute "normal! \<C-V>jl"
2emenu c Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! j"
emenu n Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu 20 Top.&File.&Save
echo S(menu_get('Foo.Bar'))
echo S(menu_get('Top'))
%emenu s Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlunmenu 
cmenu <special> 1000 Foo.Bar ix<Esc>
xnoremenu <special> 5.5.5 Foo.Bar <C-W>w
tunmenu Top.-sep-
cnoremenu icon=foo.png 20.PopUp.Foo text <lt>x>
echo S(menu_get('Top', 'o'))
echo S(menu_get('PopUp', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tlnoremenu 5.5.5 PopUp.Bar.Baz "agP
7onoremenu icon=foo.png Z.b.c <Nop>
xmenu icon=foo.png Top.&File.&Open<Tab>^O :let g:x = 1<CR>
nnoremenu 1000 Foo.Ba&r <C-W>w
emenu s Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
1,2emenu Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
emenu c Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300nnoremenu Foo text <lt>x>
nmenu icon=foo.png 10.20 Top.A\ B "agP
nnoremenu <silent> Top.A\.B :let g:x = 1<CR>
anoremenu <silent> 1000 PopUp.Bar.Baz <Cmd>let g:z = 3<CR>
noremenu Top.-sep- gg
echo S(menu_get('Top', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu icon=foo.png Top.&File.&Save <Nop>
unmenu Top.&File.&Save
xmenu <silent> <script> 3.4.5.6.7.8.9.1.2.3.4 Foo.Baz "agP
echo S(menu_info('Top.x', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu 20 Z.b.c
smenu Top.-sep- <C-W>w
anoremenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 PopUp.Foo "agP
menu 10.20 Top.&File.&Save gg
menu <special> 0 Foo.-1- text <lt>x>
amenu enable Top.&File.&Open<Tab>^O
echo execute('tmenu Z')
echo S(menu_info('Foo.Bar.Qux', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300snoremenu Top.A\.B ihello<Esc>
emenu i Foo.Bar
iunmenu Foo.Baz
unmenu! Foo.Bar
echo S(menu_get('Foo.Bar.Qux', 'n'))
echo S(menu_get('Top.&File', ''))
echo S(menu_get('Top.A B', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu <script> 20.Top.&File.&Open<Tab>^O text <lt>x>
imenu 10 Foo.Bar <Nop>
imenu disable Top
300vmenu <special> Top.&&Amp ihello<Esc>
unmenu! Foo
iunmenu Top.T<Tab>abc
echo execute('vmenu PopUp')
execute "normal! gg$v"
%emenu i Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('cmenu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu enable Foo.Nope
7imenu <silent> Top.&File.&Save :let g:x = 1<CR>
echo execute('amenu Top.A B')
echo S(menu_get('Top.A B', 'x'))
echo S(menu_info('Foo.Bar.Qux', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
onoremenu Foo.Ba&r ix<Esc>
imenu enable Foo
anoremenu Z.b.c text <lt>x>
0cmenu Foo.Bar.Qux "agP
echo S(menu_info('Top', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu <special> Foo.Ba&r :let g:y = 2<CR>
amenu <script> 3.4.5.6.7.8.9.1.2.3.4 PopUp.Bar.Baz <Cmd>let g:z = 3<CR>
onoremenu <script> 10.20 Foo.Bar.Qux text <lt>x>
echo execute('xmenu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
xmenu ]Hidden.x gg
nmenu PopUp.Bar.Baz
menutranslate x
300nnoremenu 1000 Foo.Bar.Qux "agP
cnoremenu <silent> <script> Top.A\ B ix<Esc>
echo S(menu_info('Nope', 'v'))
echo S(menu_info('Top', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu o Foo.Bar.Nope
echo S(menu_get('', 'v'))
echo S(menu_info('Top.&File', 'x'))
echo S(menu_info('Top.x', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7noremenu! <special> PopUp.Foo :let g:x = 1<CR>
7onoremenu Foo.Bar.Qux gg
7xmenu Top.&&Amp ihello<Esc>
0xmenu <script> 0 Z.b.c "agP
nmenu 20 Top.&&Amp
echo execute('amenu Nope')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7menu 5.5.5 Foo.-1- <Nop>
7amenu 10.20 Foo.Bar.Qux ihello<Esc>
300imenu <silent> <script> Foo.Baz "agP
menu <special> 10 Top.&File.&Save <Cmd>let g:z = 3<CR>
onoremenu <silent> 1000 Top.&File.&Open<Tab>^O ix<Esc>
echo S(menu_get('PopUp', 't'))
execute "normal! $"
emenu n Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('xmenu Top.x')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu disable 
imenu disable Top.&File.&Open<Tab>^O
cmenu 20.Foo.Ba&r "agP
0noremenu <special> Top.&File.&Open<Tab>^O <Cmd>let g:z = 3<CR>
inoremenu 1000 Foo.Bar :let g:y = 2<CR>
emenu c Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo.Bar.Qux', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300noremenu! 0 Top.T<Tab>abc "agP
echo S(menu_info('PopUp', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! enable Top
execute "normal! \<C-V>jl"
%emenu Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300vnoremenu <silent> <script> PopUp.Bar.Baz <Nop>
xmenu <script> 0 Foo.Bar.Qux <C-W>w
menu! enable Top.x.y
0cmenu <special> 20.Foo.Bar.Qux "agP
echo S(menu_get('Foo', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu Top.&File.&Open<Tab>^O <Nop>
300amenu icon=foo.png 0 Top.&&Amp gg
xnoremenu 5.5.5 PopUp.Foo gg
execute "normal! \<C-V>jl"
2emenu i Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get(''))
echo S(menu_get('Foo.Bar', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
unmenu! Top
emenu v Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Nope', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! <script> 3.4.5.6.7.8.9.1.2.3.4 Top.&File.&Open<Tab>^O <Nop>
7snoremenu Top.&&Amp <Cmd>let g:z = 3<CR>
echo execute('cmenu ')
echo S(menu_info('PopUp', '!'))
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu icon=foo.png 0 Foo.Ba&r gg
300tmenu Foo.Bar a tip
emenu s Foo.Nope
7amenu <special> Top.A\.B :let g:x = 1<CR>
300snoremenu <script> Top.T<Tab>abc <Cmd>let g:z = 3<CR>
echo S(menu_info('Top.&File', 's'))
echo S(menu_get('Top.x', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! 5.5.5 Foo.Bar <Nop>
nmenu 20 *
noremenu! <script> 10 Top.A\.B ix<Esc>
echo S(menu_info('', 'c'))
echo S(menu_get('Foo.Bar.Qux'))
echo S(menu_get('Top.x', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu x PopUp.Foo
unmenu! Foo.Bar.Nope
7anoremenu icon=foo.png 20.Foo.Ba&r :let g:y = 2<CR>
7onoremenu <silent> <script> 10.20 Foo.-1- <Nop>
unmenu! Foo
echo S(menu_get('Foo', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu Foo.Bar.Qux ihello<Esc>
snoremenu icon=foo.png 10 PopUp.Bar.Baz text <lt>x>
300anoremenu 1000 Top.x.y :let g:y = 2<CR>
amenu enable Top.&&Amp
echo execute('menu! Z')
echo S(menu_get('Nope', 'x'))
echo S(menu_info('', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu 20.Z.b.c ix<Esc>
tunmenu Top.-sep-
tmenu <silent> <script> 5.5.5 Top.A\.B a tip
onoremenu 1000 Foo.Bar <Cmd>let g:z = 3<CR>
echo execute('smenu Foo.Bar.Qux')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300tlmenu icon=foo.png 5.5.5 Z.b.c :let g:y = 2<CR>
0xmenu <script> 5.5.5 Top.&File.&Open<Tab>^O ihello<Esc>
execute "normal! j"
emenu n Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! \<C-V>jl"
%emenu o Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('PopUp', '!'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu 1000 Top.&File.&Open<Tab>^O :let g:x = 1<CR>
amenu disable Top.x.y
7imenu Top.&File.&Save <C-W>w
7inoremenu Foo.Bar.Qux <C-W>w
nnoremenu <special> 20.Foo text <lt>x>
imenu enable Foo
echo S(menu_get('Top.&File'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0inoremenu <script> ]Hidden.x text <lt>x>
noremenu Top.&File.&Open<Tab>^O
nmenu Foo.Bar.Qux
echo S(menu_get('PopUp'))
echo execute('xmenu Foo.Bar.Qux')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0anoremenu <silent> <script> Top.T<Tab>abc <C-W>w
vunmenu Foo
vmenu icon=foo.png 10 Top.T<Tab>abc gg
snoremenu icon=foo.png 1000 ]Hidden.x text <lt>x>
1,2emenu s Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo', 'i'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu! <silent> <script> 10.20 Top.A\.B text <lt>x>
unmenu! Top.&File.&Save
xmenu icon=foo.png 10 Top.&File.&Save <Nop>
echo S(menu_info('Top.&File', 'i'))
echo execute('xmenu Top.&File')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0noremenu! <silent> <script> 0 PopUp.Bar.Baz "agP
imenu disable Top.A\ B
noremenu! Top.x.y :let g:x = 1<CR>
anoremenu <silent> <script> Foo.Bar gg
7tlnoremenu 1000 Foo.-1- <Cmd>let g:z = 3<CR>
menu! <silent> 0 Foo.Bar text <lt>x>
echo S(menu_get('Top.&File'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cnoremenu <script> Foo.Bar.Qux <Cmd>let g:z = 3<CR>
tunmenu Top.A\ B
emenu v PopUp.Foo
echo S(menu_info('Z', '!'))
echo execute('xmenu Foo.Bar.Qux')
echo S(menu_info('Z', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300menu! Foo.Bar <C-W>w
vnoremenu 5.5.5 Foo.Bar.Qux :let g:y = 2<CR>
xmenu <script> 20.Top.&File.&Save ihello<Esc>
execute "normal! j"
emenu s Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu icon=foo.png 10 Top.&File.&Open<Tab>^O ihello<Esc>
onoremenu Foo.Bar.Qux :let g:y = 2<CR>
nmenu <script> 10.20 Foo.-1- "agP
echo S(menu_info('Foo.Bar.Qux', 'c'))
echo S(menu_get('Top.&File', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
omenu Top.A\.B <Cmd>let g:z = 3<CR>
anoremenu <special> 20.Foo.-1- "agP
execute "normal! $"
%emenu n Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tunmenu Top.&File.&Open<Tab>^O
menu 20 Foo
vnoremenu icon=foo.png 1000 Top.A\ B gg
ounmenu Z.b.c
execute "normal! V"
emenu v Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300cmenu <silent> 20.Foo.Ba&r "agP
0noremenu! Foo "agP
7tlmenu <special> Foo.Ba&r :let g:x = 1<CR>
emenu t Top.A\ B
echo S(menu_get('Top'))
2emenu n Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0noremenu Foo "agP
vmenu *
echo execute('vmenu Top.A B')
echo execute('menu! Z')
echo S(menu_info('Top.A B', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu 10.20 Foo.Baz :let g:x = 1<CR>
execute "normal! wvl"
%emenu Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo', 't'))
echo S(menu_get('Top.x', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
sunmenu Top.A\.B
nmenu <silent> 10.20 Top.-sep- ix<Esc>
echo S(menu_info('Z', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu enable Foo.Bar.Nope
nnoremenu <silent> <script> 10 PopUp.Foo :let g:x = 1<CR>
0anoremenu <silent> Foo.-1- <Nop>
echo S(menu_info('Z', 'i'))
%emenu o Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 10.20 Top.&File.&Save :let g:y = 2<CR>
ounmenu Top.&&Amp
menu! <script> 5.5.5 Top.A\.B <Nop>
0amenu <special> Foo "agP
amenu disable Top.T<Tab>abc
execute "normal! gg$v"
1,3emenu o Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu enable Top
cnoremenu 5.5.5 Z.a text <lt>x>
cmenu <silent> 10.20 Foo.Baz ihello<Esc>
echo S(menu_info('Top.A B', 's'))
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300tlnoremenu 10.20 Top.&&Amp :let g:x = 1<CR>
imenu <special> 20.Top.A\.B <C-W>w
300anoremenu Top.A\ B text <lt>x>
menu enable *
menu disable Top.&&Amp
noremenu <silent> <script> PopUp.Bar.Baz <Nop>
echo S(menu_get('Foo'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu Top.-sep-
300cmenu <script> Z.a ix<Esc>
0menu Top.A\.B <Cmd>let g:z = 3<CR>
noremenu! <silent> <script> 1000 PopUp.Bar.Baz <Cmd>let g:z = 3<CR>
menu enable Top
echo S(menu_get('Nope', '!'))
echo execute('smenu Z')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu <script> 20.Foo.Ba&r <Cmd>let g:z = 3<CR>
menu 20 Foo.Bar
0menu <special> 5.5.5 PopUp.Bar.Baz text <lt>x>
tunmenu Top
execute "normal! $"
2emenu i Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! gg$v"
%emenu n Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.&File'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
sunmenu Top.&File.&Save
amenu 20 Foo.Ba&r
echo S(menu_info('Top', 'v'))
echo S(menu_info('Foo.Bar', ''))
echo S(menu_get('Z'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vmenu enable Nope
vnoremenu <silent> PopUp.Foo gg
2emenu i Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! j"
emenu o Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300noremenu! Top.T<Tab>abc :let g:y = 2<CR>
imenu disable Foo.Nope
300tlmenu 10 Top.x.y :let g:x = 1<CR>
menu! Top.A\ B
0noremenu 10.20 Foo.Bar ix<Esc>
%emenu c Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Foo', 'v'))
echo S(menu_info('Nope', 'a'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu <script> Foo.-1- :let g:x = 1<CR>
onoremenu 1000 Top.&&Amp <C-W>w
0anoremenu <silent> <script> 1000 Foo.Bar.Qux ihello<Esc>
emenu i Z.a
echo S(menu_info('', 's'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300cmenu Z.b.c <Nop>
imenu enable *
7smenu Foo.Baz ix<Esc>
imenu enable Foo
300vmenu Top.-sep- <Nop>
execute "normal! \<C-V>jl"
1,2emenu s Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7noremenu Z.a :let g:x = 1<CR>
0vmenu <script> 0 Foo.Bar <Cmd>let g:z = 3<CR>
7vnoremenu <script> Top.-sep- gg
echo S(menu_get('', 'i'))
echo S(menu_get('PopUp', 'c'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu icon=foo.png 20.Foo text <lt>x>
7onoremenu <silent> <script> 1000 Foo.Ba&r gg
tlnoremenu Top.A\ B text <lt>x>
echo execute('imenu Foo.Bar.Qux')
echo S(menu_get(''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu *
noremenu! 10.20 Top.&File.&Save ix<Esc>
inoremenu <silent> 0 ]Hidden.x <Nop>
7menu! <silent> Top.&File.&Save text <lt>x>
tlnoremenu <special> 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar ix<Esc>
echo S(menu_get('Z', 'a'))
execute "normal! j"
emenu PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
emenu i Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
7inoremenu <silent> Foo.Bar.Qux <C-W>w
nmenu disable Top.&File.&Save
2emenu s Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! V"
1,3emenu n Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu! <special> Top.A\.B gg
tlmenu <silent> Foo.-1- gg
imenu 5.5.5 Foo.-1- <Nop>
emenu n *
300omenu <silent> 3.4.5.6.7.8.9.1.2.3.4 PopUp.Bar.Baz ix<Esc>
tlunmenu Foo.Bar
echo S(menu_get('Top'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tunmenu Top.x.y
300menu! <silent> <script> Top.&&Amp :let g:x = 1<CR>
emenu n Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nunmenu Top.&&Amp
cnoremenu <silent> 20.Top.&File.&Open<Tab>^O ix<Esc>
7tmenu <silent> ]Hidden.x a tip
emenu i Foo.Bar.Qux
imenu enable Foo
7tlmenu Top.&File.&Open<Tab>^O gg
echo S(menu_get('Foo', 'n'))
execute "normal! V"
emenu s Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
menu <special> 10 Top.A\.B <C-W>w
0nmenu <silent> <script> PopUp.Foo <Nop>
cnoremenu 1000 Top.A\ B ix<Esc>
xunmenu Z.a
echo S(menu_get('Top.x'))
echo S(menu_info('', 't'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0xmenu Foo.Bar <Cmd>let g:z = 3<CR>
execute "normal! $"
emenu s Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! wvl"
emenu c Top.A\ B
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Foo.Bar.Qux', 'tl'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cunmenu Top
nmenu 
nmenu 20 Top.&File.&Open<Tab>^O
7anoremenu icon=foo.png Top.x.y <C-W>w
xnoremenu icon=foo.png 10 Z.a text <lt>x>
echo S(menu_get('Top.&File', ''))
emenu c Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Z', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0noremenu! <script> Foo.Ba&r ihello<Esc>
300xmenu <silent> <script> Top.&&Amp <C-W>w
inoremenu <silent> <script> 5.5.5 Z.b.c <C-W>w
sunmenu Foo.-1-
7cnoremenu icon=foo.png 20.Foo ix<Esc>
echo S(menu_get('Foo.Bar.Qux', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
emenu o *
xunmenu Top.x.y
300anoremenu 1000 Foo.Bar.Qux text <lt>x>
menutranslate Foo Fu
menu Top.-sep-
echo S(menu_get('Z'))
execute "normal! j"
emenu n Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu Foo
7nmenu Top.&File.&Save :let g:y = 2<CR>
0cmenu <silent> <script> 10 Top.&File.&Open<Tab>^O gg
echo S(menu_get('Z'))
execute "normal! V"
emenu c Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu <script> 10.20 Top.&&Amp text <lt>x>
emenu o Top.A\.B
vmenu Foo
anoremenu <script> Top.&File.&Open<Tab>^O ihello<Esc>
echo S(menu_get('Foo.Bar.Qux', ''))
echo S(menu_get('Top.A B', 't'))
echo S(menu_info('', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nmenu 20 Z.b.c
emenu i Foo.Ba&r
ounmenu *
noremenu! Foo ihello<Esc>
echo S(menu_get('Foo.Bar.Qux', 'n'))
execute "normal! $"
emenu Nope
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.&File'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
snoremenu <script> Foo.-1- ihello<Esc>
7anoremenu Foo.Ba&r <Cmd>let g:z = 3<CR>
emenu v 
omenu icon=foo.png 3.4.5.6.7.8.9.1.2.3.4 Foo.Bar.Qux :let g:y = 2<CR>
0nmenu <silent> 3.4.5.6.7.8.9.1.2.3.4 Foo.Ba&r <Cmd>let g:z = 3<CR>
echo S(menu_info('Top.&File', 'c'))
echo S(menu_get('Top', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
sunmenu Foo
smenu icon=foo.png 10 Top.x.y gg
vnoremenu 3.4.5.6.7.8.9.1.2.3.4 Foo.-1- ix<Esc>
emenu i PopUp.Bar.Baz
menu! <special> 1000 Foo.Bar.Qux ihello<Esc>
noremenu <script> 20.Top.A\ B :let g:y = 2<CR>
echo S(menu_get('Top.x', 'a'))
echo S(menu_info('PopUp', 'i'))
echo S(menu_info('Foo.Bar.Qux', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
imenu <silent> 0 Top.A\ B "agP
inoremenu Top.A\ B ihello<Esc>
unmenu Foo
nmenu enable Nope
7amenu <script> Foo.Bar ix<Esc>
0onoremenu Foo.Bar :let g:x = 1<CR>
echo S(menu_get('Nope', 'o'))
echo execute('amenu Foo.Bar')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
300snoremenu <script> Top.&&Amp :let g:y = 2<CR>
echo S(menu_get(''))
emenu v Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
anoremenu icon=foo.png 0 Foo.-1- <C-W>w
tlmenu <special> 10.20 Top.T<Tab>abc ihello<Esc>
amenu 20 *
300omenu <silent> <script> 20.Top.&File.&Open<Tab>^O <Nop>
nmenu <silent> 10.20 Top.A\.B ihello<Esc>
7cnoremenu <silent> Z.a <Nop>
echo S(menu_get('Foo.Bar.Qux', 'x'))
echo execute('menu Top')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cnoremenu 5.5.5 PopUp.Foo <Nop>
7nmenu <silent> Top.A\.B <Nop>
xnoremenu 3.4.5.6.7.8.9.1.2.3.4 Top.&File.&Save "agP
7vmenu ]Hidden.x <Nop>
300noremenu! <silent> <script> Foo.Ba&r ihello<Esc>
smenu <silent> <script> 20.Foo.Ba&r "agP
echo execute('tmenu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu <special> Z.b.c :let g:y = 2<CR>
menutranslate &File &Fichier
execute "normal! gg$v"
emenu Top.x.y
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0xmenu <special> 20.]Hidden.x text <lt>x>
7omenu 5.5.5 Foo.-1- :let g:x = 1<CR>
300menu Foo <C-W>w
0omenu Top.A\ B <C-W>w
sunmenu Top.&File.&Open<Tab>^O
300xnoremenu Top.T<Tab>abc :let g:x = 1<CR>
echo S(menu_info('Top.&File', 'a'))
echo S(menu_get('Foo.Bar.Qux', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu <silent> 5.5.5 Z.b.c ihello<Esc>
noremenu 10 Foo.Ba&r ix<Esc>
nmenu 20 Z.b.c
0nmenu icon=foo.png PopUp.Bar.Baz <Cmd>let g:z = 3<CR>
unmenu! Top.A\ B
amenu disable Top.T<Tab>abc
execute "normal! V"
emenu i Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_info('Top.&File', ''))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
noremenu Foo.Bar.Nope
cunmenu Top.&&Amp
300omenu <silent> Top.&File.&Save text <lt>x>
noremenu icon=foo.png 5.5.5 ]Hidden.x "agP
imenu disable Top.&File.&Save
tlmenu icon=foo.png 20.Top.x.y gg
echo S(menu_get('PopUp', '!'))
echo S(menu_get('Foo.Bar.Qux', 'v'))
echo execute('nmenu Z')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu 20 Top
7xnoremenu <special> 5.5.5 Top.x.y ix<Esc>
300onoremenu <special> Top.A\.B :let g:x = 1<CR>
aunmenu Z.b.c
echo S(menu_get('Z', 's'))
execute "normal! gg$v"
%emenu n Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu 10.20 Top.A\ B text <lt>x>
emenu v Foo.Bar
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo execute('menu! Foo.Bar')
execute "normal! V"
1,2emenu v Top.&File.&Save
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
nnoremenu Top.-sep- ihello<Esc>
inoremenu Top.&File.&Open<Tab>^O <Cmd>let g:z = 3<CR>
300xmenu icon=foo.png Top.x.y ihello<Esc>
xunmenu Top.&&Amp
emenu t Top.A\ B
cnoremenu <special> Top.A\ B "agP
echo S(menu_info('Top.x', 'tl'))
execute "normal! wvl"
1,2emenu n Foo.Baz
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
tmenu <silent> Foo.Bar tip two
0vnoremenu <silent> PopUp.Bar.Baz :let g:y = 2<CR>
cmenu <special> 0 Z.b.c ix<Esc>
menu 
echo S(menu_info('Foo.Bar.Qux', 'o'))
echo S(menu_get('PopUp', 'a'))
execute "normal! wvl"
emenu o PopUp.Foo
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
vnoremenu 3.4.5.6.7.8.9.1.2.3.4 Top.A\.B ix<Esc>
noremenu <special> Top.x.y text <lt>x>
cunmenu Top.&File.&Save
echo S(menu_info('Foo.Bar', 'v'))
execute "normal! $"
1,2emenu c Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
execute "normal! wvl"
emenu i Z.a
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0noremenu! Z.b.c <Nop>
echo S(menu_info('Foo.Bar.Qux', 'v'))
echo S(menu_get('Nope', 'a'))
echo S(menu_info('PopUp', 'o'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu 20 ]Hidden.x
menu <silent> <script> 1000 Foo.Bar.Qux <Cmd>let g:z = 3<CR>
echo S(menu_get('Nope', 'v'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
cmenu 1000 Z.a :let g:y = 2<CR>
sunmenu Z.a
tlunmenu Foo.Ba&r
xunmenu Top.T<Tab>abc
cmenu icon=foo.png 20.Z.a <Cmd>let g:z = 3<CR>
nmenu 1000 Foo.Bar <Nop>
echo S(menu_info('Nope', '!'))
echo S(menu_get('Top.A B'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0vmenu <script> Z.a :let g:y = 2<CR>
amenu disable Top.&File.&Open<Tab>^O
7nnoremenu 1000 Top.x.y gg
7onoremenu <silent> 0 Top.-sep- "agP
menu icon=foo.png 10 Top.&File.&Open<Tab>^O ihello<Esc>
7nnoremenu <special> Top.T<Tab>abc ix<Esc>
echo S(menu_get('PopUp'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
sunmenu Foo.Nope
emenu c Foo.Bar
emenu i PopUp.Bar.Baz
7nnoremenu 3.4.5.6.7.8.9.1.2.3.4 Foo.Baz <C-W>w
emenu v Foo.Bar.Qux
echo get(g:, 'x', 0) get(g:, 'y', 0) get(g:, 'z', 0) mode() getpos('.')[1:2] getline(1, '$') getreg('"')
echo S(menu_get('Top.A B'))
echo S(menu_get('Top.A B', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0tmenu icon=foo.png Foo.Ba&r a tip
amenu Top.-sep- <Cmd>let g:z = 3<CR>
vmenu enable Top.&File.&Open<Tab>^O
echo S(menu_info('PopUp', 'i'))
echo S(menu_get('Top.&File', 'x'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0onoremenu <script> Z.b.c ihello<Esc>
0nmenu Z.b.c text <lt>x>
menu 20 Nope
echo execute('imenu PopUp')
echo S(menu_get('Top.A B'))
echo S(menu_info('Z', 'n'))
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
0cmenu <silent> 5.5.5 Foo.-1- gg
300noremenu icon=foo.png 0 Foo <Cmd>let g:z = 3<CR>
7xnoremenu <silent> <script> Top.T<Tab>abc ihello<Esc>
menu 20.Foo.Bar :let g:x = 1<CR>
echo execute('amenu ')
"---
function! S(x) abort
  if type(a:x) == v:t_dict
    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . S(a:x[k])}), ', ') . '}'
  elseif type(a:x) == v:t_list
    return '[' . join(map(copy(a:x), {_, v -> S(v)}), ', ') . ']'
  endif
  return string(a:x)
endfunction
call setline(1, ['abc def', 'second line', 'third'])
amenu disable Top.x.y
echo S(menu_info('Foo.Bar', 'n'))
echo S(menu_get('Z'))
