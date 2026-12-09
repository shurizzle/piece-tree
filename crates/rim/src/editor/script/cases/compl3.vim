set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
normal! gg1G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
normal! gg2G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
resize 10
normal! gg60G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
normal! gg2G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg10G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
normal! gg1G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
normal! gg6G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg61G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
normal! gg3G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
call cursor(11, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg60G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
split
normal! gg1G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
normal! gg31G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
normal! gg60G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
split
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg10G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
normal! gg11G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
normal! gg4G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
normal! gg3G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
normal! gg31G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg2G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
normal! gg30G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
normal! gg2G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
normal! gg20G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg20G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg2G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg2G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
call cursor(61, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
normal! gg10G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg20G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
normal! gg1G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg4G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
normal! gg2G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
normal! gg31G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
normal! gg31G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
normal! gg21G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
normal! gg20G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
normal! gg61G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
normal! gg1G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
normal! gg11G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
normal! gg20G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
normal! gg21G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg2G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
split
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
normal! gg2G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
resize 10
call cursor(61, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
normal! gg21G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg61G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg20G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
normal! gg1G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
normal! gg1G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
normal! gg60G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
normal! gg30G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
normal! gg1G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
normal! gg31G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
normal! gg31G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
normal! gg6G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg60G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
normal! gg1G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
normal! gg2G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
normal! gg2G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
normal! gg21G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
normal! gg10G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
normal! gg2G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
normal! gg11G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
call cursor(31, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg16G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
normal! gg11G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
normal! gg30G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
normal! gg2G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
normal! gg31G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
normal! gg11G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
resize 10
normal! gg60G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
normal! gg60G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
normal! gg1G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg1G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
normal! gg1G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
normal! gg2G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg10G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
normal! gg1G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
normal! gg2G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg11G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg1G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
normal! gg2G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
resize 10
normal! gg60G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
normal! gg6G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
normal! gg10G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
normal! gg6G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
split
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
normal! gg31G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
normal! gg20G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
normal! gg1G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
normal! gg2G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
normal! gg31G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
resize 10
normal! gg31G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg30G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg4G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
normal! gg21G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
normal! gg2G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
normal! gg30G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
normal! gg21G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
normal! gg20G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
normal! gg31G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
normal! gg21G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg11G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg20G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg31G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg61G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
normal! gg2G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
normal! gg11G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
normal! gg4G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg16G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
normal! gg2G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
normal! gg1G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
resize 10
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg31G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
normal! gg61G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
resize 10
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
call cursor(21, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg3G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
normal! gg16G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
normal! gg1G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg11G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
normal! gg16G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg11G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
resize 10
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
normal! gg31G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
normal! gg21G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg21G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg2G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg61G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg11G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
normal! gg30G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
normal! gg2G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
normal! gg11G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
split
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
normal! gg20G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
normal! gg4G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
normal! gg30G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg16G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
normal! gg3G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
resize 10
normal! gg2G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
normal! gg2G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
normal! gg1G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg30G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
normal! gg6G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
call cursor(61, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg2G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
call cursor(21, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
normal! gg31G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
normal! gg11G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
normal! gg4G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg16G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg60G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
normal! gg2G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
normal! gg6G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
normal! gg30G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
normal! gg4G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
normal! gg4G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg21G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg1G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg6G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
normal! gg31G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
normal! gg2G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
call cursor(11, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
normal! gg61G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg61G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
normal! gg11G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
resize 10
normal! gg2G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg21G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
normal! gg3G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
normal! gg2G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
normal! gg4G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
normal! gg1G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
normal! gg6G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
split
normal! gg31G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
normal! gg3G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
normal! gg31G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg3G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg2G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
normal! gg31G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
normal! gg1G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
normal! gg11G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
normal! gg16G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
normal! gg1G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg61G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
normal! gg2G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
normal! gg2G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg20G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
normal! gg2G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg30G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg2G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
normal! gg10G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
split
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg10G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
normal! gg10G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
normal! gg4G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
call cursor(21, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
normal! gg60G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg2G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
split
normal! gg1G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
call cursor(11, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
call cursor(11, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
call cursor(31, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
normal! gg3G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg10G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
normal! gg20G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
normal! gg21G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
normal! gg1G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg61G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
normal! gg11G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
call cursor(31, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg61G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
normal! gg21G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
normal! gg11G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
normal! gg1G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
normal! gg2G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
normal! gg1G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
normal! gg31G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
normal! gg2G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
normal! gg31G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg4G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
normal! gg31G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
normal! gg4G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg11G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
resize 10
call cursor(61, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg16G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
normal! gg21G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
normal! gg2G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
call cursor(31, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
normal! gg16G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
split
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg11G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
normal! gg21G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
call cursor(61, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
normal! gg1G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
normal! gg1G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
normal! gg1G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg11G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg60G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg16G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg1G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
normal! gg2G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
resize 10
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
normal! gg4G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
normal! gg20G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg2G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
normal! gg2G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg3G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg2G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg2G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg2G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
normal! gg2G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
normal! gg1G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
normal! gg6G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
normal! gg31G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
normal! gg2G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
vertical resize 30
normal! gg21G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
normal! gg16G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
normal! gg2G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
normal! gg60G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
normal! gg21G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg11G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
split
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
normal! gg11G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
normal! gg4G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
normal! gg2G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
normal! gg31G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
normal! gg2G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
normal! gg60G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg30G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
normal! gg31G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg20G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg20G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
normal! gg3G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg3G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
normal! gg16G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
normal! gg20G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
resize 10
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
normal! gg60G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
resize 10
normal! gg61G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
normal! gg60G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
call cursor(21, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
normal! gg31G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
call cursor(11, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
resize 10
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
call cursor(11, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
normal! gg3G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
normal! gg60G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
normal! gg1G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
split
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
normal! gg11G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
normal! gg31G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
normal! gg1G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
normal! gg3G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
normal! gg2G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
normal! gg21G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
normal! gg11G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg61G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
normal! gg31G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
normal! gg2G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
normal! gg6G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
normal! gg2G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
call cursor(31, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
normal! gg2G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
call cursor(31, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
normal! gg60G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
normal! gg1G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
normal! gg2G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
normal! gg11G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
call cursor(4, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
call cursor(31, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
call cursor(31, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,longest
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
normal! gg11G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
normal! gg11G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg31G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
split
normal! gg6G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
normal! gg3G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
vertical resize 30
normal! gg30G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
vertical resize 30
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
split
call cursor(21, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
normal! gg1G
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
vsplit
split
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set laststatus=2
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumheight=5
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
split
resize 10
call cursor(61, 1)
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
split
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
normal! gg31G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
vertical resize 30
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
vsplit
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noinsert
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
split
resize 10
call cursor(31, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
call cursor(21, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
normal! gg16G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
vsplit
call cursor(11, 1)
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
normal! gg1G
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
split
normal! gg3G
silent call feedkeys("A\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'wo'])
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
call cursor(4, 1)
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cmdheight=3
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'wo'])
normal! gg1G
silent call feedkeys("A\<C-N>\<C-P>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=

function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
split
normal! gg1G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set number
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
vsplit
vertical resize 30
normal! gg2G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menu,noselect
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
normal! gg1G
silent call feedkeys("Ax\<F2>\<Esc>", 'xt')
echo g:r
"---
set number signcolumn=yes pumwidth=25
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal woam woan woao woap woaq woar woas woat woau woav woaw woax woay woaz woba wobb wobc wobd', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
call cursor(11, 1)
silent call feedkeys("A\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone,noselect pumheight=4
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'wo'])
split
resize 10
call cursor(11, 1)
silent call feedkeys("A\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set cot=menuone
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'filler line 30 ', 'filler line 31 ', 'filler line 32 ', 'filler line 33 ', 'filler line 34 ', 'filler line 35 ', 'filler line 36 ', 'filler line 37 ', 'filler line 38 ', 'filler line 39 ', 'filler line 40 ', 'filler line 41 ', 'filler line 42 ', 'filler line 43 ', 'filler line 44 ', 'filler line 45 ', 'filler line 46 ', 'filler line 47 ', 'filler line 48 ', 'filler line 49 ', 'filler line 50 ', 'filler line 51 ', 'filler line 52 ', 'filler line 53 ', 'filler line 54 ', 'filler line 55 ', 'filler line 56 ', 'filler line 57 ', 'filler line 58 ', 'filler line 59 ', 'wo'])
call cursor(61, 1)
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set nowrap
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
call cursor(4, 1)
silent call feedkeys("A\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
"---
set signcolumn=yes
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac woad woae woaf woag woah woai woaj woak woal', 'filler line 1 ', 'filler line 2 ', 'wo'])
split
resize 10
normal! gg3G
silent call feedkeys("A\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:r
"---
set pumwidth=30
function! S(d) abort
  return join(map(sort(keys(a:d)), 'v:val . "=" . string(a:d[v:val])'), ',')
endfunction
inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>
call setline(1, ['filler line 0 woaa woab woac', 'filler line 1 ', 'filler line 2 ', 'filler line 3 ', 'filler line 4 ', 'filler line 5 ', 'filler line 6 ', 'filler line 7 ', 'filler line 8 ', 'filler line 9 ', 'filler line 10 ', 'filler line 11 ', 'filler line 12 ', 'filler line 13 ', 'filler line 14 ', 'filler line 15 ', 'filler line 16 ', 'filler line 17 ', 'filler line 18 ', 'filler line 19 ', 'filler line 20 ', 'filler line 21 ', 'filler line 22 ', 'filler line 23 ', 'filler line 24 ', 'filler line 25 ', 'filler line 26 ', 'filler line 27 ', 'filler line 28 ', 'filler line 29 ', 'wo'])
vsplit
split
normal! gg31G
silent call feedkeys("A\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:r
