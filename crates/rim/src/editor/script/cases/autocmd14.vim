let g:l = []
au CmdlineEnter * call add(g:l, ['E', expand('<amatch>'), expand('<afile>'), copy(v:event), getcmdtype(), getcmdline(), mode()])
au CmdlineLeavePre * call add(g:l, ['LP', expand('<amatch>'), char2nr(v:char), getcmdline()])
au CmdlineLeave * call add(g:l, ['L', expand('<amatch>'), copy(v:event), char2nr(v:char), getcmdline(), mode()])
silent call feedkeys(":let g:x = 1\<CR>", 'xt')
echo g:l g:x
"---
let g:l = []
au CmdlineEnter * call add(g:l, ['E', expand('<amatch>'), copy(v:event)])
au CmdlineLeavePre * call add(g:l, ['LP', char2nr(v:char)])
au CmdlineLeave * call add(g:l, ['L', copy(v:event), char2nr(v:char)])
silent call feedkeys(":let g:x = 1\<CR>", 'x')
silent call feedkeys(":abc\<Esc>", 'xt')
silent call feedkeys(":abc\<C-C>", 'xt')
silent call feedkeys(":\<BS>", 'xt')
silent call feedkeys(":a\<BS>\<BS>", 'xt')
silent call feedkeys(":\<Del>", 'xt')
call setline(1, 'xyz')
silent call feedkeys("/xyz\<CR>", 'x')
silent call feedkeys("?xyz\<Esc>", 'xt')
echo g:l
"---
let g:l = []
au CmdlineChanged * call add(g:l, ['C', expand('<amatch>'), copy(v:event), getcmdline(), getcmdpos()])
au CursorMovedC * call add(g:l, ['M', expand('<amatch>'), getcmdline(), getcmdpos()])
silent call feedkeys(":ab\<Left>\<Left>\<Right>x\<BS>\<Home>\<End>\<C-U>\<Esc>", 'xt')
echo g:l
"---
let g:l = []
au CmdlineChanged * call add(g:l, ['C', getcmdline(), getcmdpos()])
au CursorMovedC * call add(g:l, ['M', getcmdline(), getcmdpos()])
silent call feedkeys(":ech\<Tab>\<C-W>\<Esc>", 'xt')
silent call feedkeys(":let x = 1\<CR>:\<Up>\<Esc>", 'xt')
echo g:l
"---
let g:l = []
au CmdlineEnter * call add(g:l, ['E', expand('<amatch>'), copy(v:event)])
au CmdlineLeave * call add(g:l, ['L', expand('<amatch>'), copy(v:event)])
au CmdlineChanged * call add(g:l, ['C', expand('<amatch>'), copy(v:event), getcmdline()])
silent call feedkeys("i\<C-R>=3\<CR>\<Esc>", 'xt')
redraw
echo g:l getline(1)
"---
let g:l = []
au CmdlineLeave * let v:event.abort = 1
silent call feedkeys(":let g:y = 1\<CR>", 'xt')
echo get(g:, 'y', 'none')
au! CmdlineLeave
au CmdlineLeave * call add(g:l, copy(v:event)) | let v:event.abort = 0
silent call feedkeys(":let g:y = 2\<Esc>", 'xt')
echo get(g:, 'y', 'none') g:l
"---
let g:l = []
au CmdlineEnter * call add(g:l, ['E', expand('<amatch>'), copy(v:event)])
au CmdlineLeave * call add(g:l, ['L', expand('<amatch>'), copy(v:event), char2nr(v:char)])
au CmdwinEnter * call add(g:l, ['WE', expand('<amatch>'), expand('<afile>'), winnr('$'), &buftype, mode()])
au CmdwinLeave * call add(g:l, ['WL', expand('<amatch>'), winnr('$'), getcmdwintype()])
silent call feedkeys(":\"\<C-F>\<CR>", 'x')
silent call feedkeys("q:ilet g:z = 4\<Esc>\<CR>", 'x')
silent call feedkeys("q/\<C-C>\<Esc>", 'xt')
silent call feedkeys("q:\<C-C>\<C-C>", 'x')
redraw
echo g:l g:z
"---
let g:l = []
au CmdlineEnter * call add(g:l, ['E', expand('<amatch>'), copy(v:event), getcmdtype()])
au CmdlineLeave * call add(g:l, ['L', expand('<amatch>'), copy(v:event)])
silent call feedkeys(":let x =<< END\<CR>a\<CR>END\<CR>", 'xt')
silent call feedkeys(":append\<CR>b\<CR>.\<CR>", 'xt')
silent call feedkeys(":function F()\<CR>return 1\<CR>endfunction\<CR>", 'xt')
echo g:l x getline(1, '$') F()
"---
let g:l = []
au CmdlineEnter * call add(g:l, 'E') | let g:l += [mode(1)]
au ModeChanged * call add(g:l, expand('<amatch>'))
au CmdlineLeave * call add(g:l, 'L')
silent call feedkeys(":\<Esc>", 'xt')
normal! :let g:w = 5
echo g:l
