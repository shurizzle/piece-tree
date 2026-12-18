echo &ar &l:ar &g:ar
setlocal noar
echo &ar &l:ar &g:ar
set ar?
setlocal ar?
setlocal ar<
echo &ar &l:ar
setglobal noar
echo &ar &l:ar
set ar&
echo &ar &l:ar
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
let g:log = []
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
normal! 4G$
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
let g:log = []
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
undo
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
undo
redo
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
set undoreload=0
checktime
undo
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
setlocal noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
setglobal noautoread
setlocal autoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
split
normal! 5G
wincmd w
checktime
echo line('.', win_getid(1)) line('.', win_getid(2))
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call setline(1, 'changed')
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call setline(1, 'changed')
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
set noautoread
checktime
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
set noautoread
checktime
call writefile(['p'], 'fa')
call system('touch -t 202001010002 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call system('touch -t 202001010005 fa')
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call system('touch -t 202001010005 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call setfperm('fa', 'r--------')
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call setfperm('fa', 'r--------')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call setfperm('fa', 'r--------')
call setline(1, 'changed')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call delete('fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call delete('fa')
checktime
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call delete('fa')
checktime
call writefile(['back'], 'fa')
call system('touch -t 202001010003 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call delete('fa')
checktime
call writefile(['back'], 'fa')
call system('touch -t 202001010003 fa')
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call delete('fa')
call setline(1, 'changed')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
edit nw
call writefile(['n'], 'nw')
call system('touch -t 202001010004 nw')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
edit nw
call writefile(['n'], 'nw')
call system('touch -t 202001010004 nw')
checktime
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
edit nw
call writefile(['n'], 'nw')
call system('touch -t 202001010004 nw')
checktime
call writefile(['m'], 'nw')
call system('touch -t 202001010005 nw')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
edit nw
w
call writefile(['n'], 'nw')
call system('touch -t 202001010004 nw')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * call add(g:log, ['FileChangedShell', expand('<afile>:t'), v:fcs_reason, v:fcs_choice])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * call add(g:log, ['FileChangedShell', expand('<afile>:t'), v:fcs_reason, v:fcs_choice])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * call add(g:log, ['FileChangedShell', expand('<afile>:t'), v:fcs_reason, v:fcs_choice])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call setline(1, 'changed')
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * call add(g:log, ['FileChangedShell', expand('<afile>:t'), v:fcs_reason, v:fcs_choice])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call setfperm('fa', 'r--------')
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * call add(g:log, ['FileChangedShell', expand('<afile>:t'), v:fcs_reason, v:fcs_choice])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call system('touch -t 202001010006 fa')
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * call add(g:log, ['FileChangedShell', expand('<afile>:t'), v:fcs_reason, v:fcs_choice])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call delete('fa')
checktime
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * call add(g:log, ['FileChangedShell', v:fcs_reason]) | let v:fcs_choice = 'reload'
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * call add(g:log, ['FileChangedShell', v:fcs_reason]) | let v:fcs_choice = 'reload'
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call setline(1, 'changed')
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * call add(g:log, ['FileChangedShell', v:fcs_reason]) | let v:fcs_choice = 'reload'
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call delete('fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * call add(g:log, ['FileChangedShell', v:fcs_reason]) | let v:fcs_choice = 'edit'
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * call add(g:log, ['FileChangedShell', v:fcs_reason]) | let v:fcs_choice = 'edit'
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
setlocal ff=dos
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * call add(g:log, ['FileChangedShell', v:fcs_reason]) | let v:fcs_choice = 'reload'
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
setlocal ff=dos
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * call add(g:log, ['FileChangedShell', v:fcs_reason]) | let v:fcs_choice = 'ask'
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * call add(g:log, ['FileChangedShell', v:fcs_reason]) | let v:fcs_choice = 'ask'
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call delete('fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * call add(g:log, ['FileChangedShell', v:fcs_reason]) | let v:fcs_choice = 'other'
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * bwipe!
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * call setline(1, 'in au')
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShell * checktime
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
au FileChangedShellPost * call add(g:log, getline(1, '$'))
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
edit gb
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
edit gb
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime 1
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
edit gb
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
set noautoread
checktime 1
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
checktime 99
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
checktime x
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
1checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
edit gb
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo 'mid' getbufline(1, 1, '$')
buffer 1
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
edit gb
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
set noautoread
buffer 1
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
edit gb
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
edit fa
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
edit gb
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
set noautoread
edit fa
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
edit gb
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
edit! fa
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
set nohidden
edit gb
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
set noautoread
edit fa
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
tabnew gb
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
setlocal bt=nofile
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
setlocal bt=nowrite
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
file ot
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
file ot
call writefile(['o'], 'ot')
call system('touch -t 202001010007 ot')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
file ot
w
call writefile(['o'], 'ot')
call system('touch -t 202001010007 ot')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call setline(1, 'changed')
w
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call setline(1, 'changed')
w
call writefile(['w'], 'fa')
call system('touch -t 202001010008 fa')
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
w!
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
w! ot
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
2,3w! >>
set noautoread
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
normal! 2Gma4Gmb
setlocal sw=3 fdm=manual
1,3fold
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo getpos("'a") getpos("'b") &sw foldclosed(1) foldclosed(2)
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
setlocal ft=xyz
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo &ft
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
setlocal ro
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
checktime
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
set noautoread
split
enew
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
drop fa
echo &l:ar
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
set noautoread
normal! x
split
enew
call writefile(['x', 'y', 'z'], 'fa')
call system('touch -t 202001010001 fa')
drop fa
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
set diffopt-=linematch:40
diffthis
call writefile(['a', 'b'], 'gb')
call system('touch -t 202001010000 gb')
vsplit gb
diffthis
call writefile(['a', 'B'], 'gb')
call system('touch -t 202001010009 gb')
diffupdate!
echo getbufline('gb', 1, '$') diff_filler(2) diff_hlID(2, 1)
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
diffthis
call writefile(['a', 'b'], 'gb')
call system('touch -t 202001010000 gb')
vsplit gb
diffthis
call writefile(['a', 'B'], 'gb')
call system('touch -t 202001010009 gb')
diffupdate
echo getbufline('gb', 1, '$')
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
"---
let g:log = []
for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | exe 'au' e '* call add(g:log, [' . string(e) . ', expand("<afile>:t")])' | endfor
au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])
call writefile(['a', 'b', 'c', 'd', 'e'], 'fa')
call system('touch -t 202001010000 fa')
edit fa
diffthis
call writefile(['a', 'b'], 'gb')
call system('touch -t 202001010000 gb')
vsplit gb
diffthis
call writefile(['a', 'B'], 'gb')
call system('touch -t 202001010009 gb')
set noautoread
diffupdate!
echo getbufline('gb', 1, '$')
echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})
