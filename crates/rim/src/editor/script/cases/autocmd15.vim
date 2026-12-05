call setline(1, ['abc', 'def'])
let g:l = []
au MarkSet * call add(g:l, [expand('<amatch>'), expand('<afile>'), expand('<abuf>'), [v:event.name, v:event.line, v:event.col]])
mark a
echo g:l
sleep 1m
echo g:l
normal! jlmb
echo g:l
call setpos("'c", [0, 2, 3, 0])
call feedkeys("hmd", 'x')
echo g:l
sleep 1m
echo g:l
"---
call setline(1, ['abc', 'def'])
let g:l = []
au MarkSet * call add(g:l, [expand('<amatch>'), [v:event.name, v:event.line, v:event.col]])
normal! m'm`mAm[
call setpos("'<", [0, 2, 1, 0])
call setpos("']", [0, 1, 2, 0])
call setpos("'x", [0, 0, 0, 0])
call setpos("''", [0, 2, 1, 0])
call setpos("'\"", [0, 2, 1, 0])
2mark e
2k f
sleep 1m
echo g:l
"---
call setline(1, ['abc', 'def'])
let g:l = []
au MarkSet a call add(g:l, ['a', bufnr()])
au MarkSet [b-z] call add(g:l, ['other', expand('<amatch>')])
normal! ma
new
call setline(1, 'x')
normal! mb
sleep 1m
echo g:l bufnr()
