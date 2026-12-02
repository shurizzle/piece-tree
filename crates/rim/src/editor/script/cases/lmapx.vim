mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lnoremap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | lmap X Y| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap X Y| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | imap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | inoremap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | imap a Z| catch | echo v:exception | endtry
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap ab XY| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a b| catch | echo v:exception | endtry
try | lmap b a| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | cmap a Z| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap <F5> X| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=2| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=0| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=1 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("izaz\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | execute "normal iabab\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>aa\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("ra", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys("fa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'aab'\<CR>", "xt") | catch | echo v:exception | endtry
echo get(g:,'x','none')
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | setlocal iminsert=1| catch | echo v:exception | endtry
try | set iminsert=0 imsearch=1| catch | echo v:exception | endtry
try | call feedkeys(":s/a\<C-^>a/Q/\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | call feedkeys("i\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | set iminsert=1| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | call feedkeys("i\<C-^>\<C-^>\<C-^>a\<Esc>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=1 | catch | echo v:exception | endtry
try | new | catch | echo v:exception | endtry
try | echo &iminsert | catch | echo v:exception | endtry
try | wincmd p | catch | echo v:exception | endtry
try | echo &iminsert | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set iminsert=3 | catch | echo v:exception | endtry
echo &iminsert
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | lmap a X| catch | echo v:exception | endtry
try | set imsearch=-2 | catch | echo v:exception | endtry
echo &imsearch
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch
"---
mapclear | mapclear!
abclear
call setline(1, ['abc def', 'second'])
normal gg0
try | set iminsert?| catch | echo v:exception | endtry
try | set imsearch?| catch | echo v:exception | endtry
try | set imi=1| catch | echo v:exception | endtry
try | set imi?| catch | echo v:exception | endtry
try | set ims=1| catch | echo v:exception | endtry
try | set ims?| catch | echo v:exception | endtry
try | set iminsert&| catch | echo v:exception | endtry
try | set ims&| catch | echo v:exception | endtry
try | set ims? imi?| catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() &iminsert &imsearch