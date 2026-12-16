set report=0
call setline(1, ['xax', 'bab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 2,$s/b/X\rY/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'éa', 'bab', '', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/$/X\rY/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'éa', 'éa', 'b', ''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/$/\=add(g:log, getline(line('.') + 1))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/b$/\=add(g:log, line('$') . "|" . getline(line('.') + 1))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'ba', 'ba', 'a'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 3,$s/$/\=add(g:log, line('$') . "|" . line('.') . ':' . col('.') . "|" . getline('.'))[-1] . "Z\rW"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'éa', 'ab', 'bab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/b$/\=add(g:log, getline('.') . "|" . line('.') . ':' . col('.') . "|" . submatch(0))[-1] . "Z\rW"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'aa b', 'aa b', 'éa'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 1,4s/b\nb/X/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', '', 'b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! s/^/\=add(g:log, line('$'))[-1] . "Z\rW"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'ab', ''])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, submatch(0))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b/\=add(g:log, getline('.') . "|" . getline(line('.') - 1))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'xax', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/a\n/\=add(g:log, string(getline(1, '$')) . "|" . getline(line('.') - 1) . "|" . getline(line('.') + 1)) == [] ? ['p', 'q'] : ['p', 'q']/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b\nb/\=add(g:log, line('.') . ':' . col('.') . "|" . getline(line('.') - 1)) == [] ? ['p', 'q'] : ['p', 'q']/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ab', '', 'ab', 'ba'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! 1,4s/a\n/\=add(g:log, getline(line('.') + 1) . "|" . line('$') . "|" . getline('.')) == [] ? ['p', 'q'] : ['p', 'q']/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'b', 'ab', 'ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, getline(line('.') - 1) . "|" . getline('.') . "|" . string(getline(1, '$')))[-1]/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'a', 'ba'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 1,1s/x\na/\=add(g:log, line('$'))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'b', 'ab', 'ba'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 1,2s/\n//g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'éa', 'ab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/$/\=add(g:log, getline('.'))[-1] . "\r"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/\n/\=add(g:log, submatch(0) . "|" . string(getline(1, '$')))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/b/\=add(g:log, getline(line('.') - 1))[-1] . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'aa b', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 3,$s/b\nb/\=add(g:log, line('$'))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/b/\=add(g:log, line('$'))[-1] . "Z\rW"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/\n/\=add(g:log, line('$') . "|" . submatch(0))[-1]/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/b\nb//
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a\n/\=add(g:log, getline(line('.') + 1) . "|" . line('$'))[-1] . "\r"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', '', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/a/\=add(g:log, getline(line('.') + 1) . "|" . submatch(0))[-1] . "\r"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'xax', 'bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 3,$s/\n/X/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'bab', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,3s/a./X/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', '', 'aa b', 'xax', 'b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/x\na/\=add(g:log, line('.') . ':' . col('.'))[-1]/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'xax', 'ab', 'ab', 'bab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 3,$s/a./\=add(g:log, line('.') . ':' . col('.'))[-1] . "Z\rW"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, getline(line('.') - 1) . "|" . line('.') . ':' . col('.')) == [] ? ['p', 'q'] : ['p', 'q']/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'a'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/\nb/\=add(g:log, line('$') . "|" . string(getline(1, '$')) . "|" . getline('.'))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, [''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/b\nb/\=add(g:log, getline(line('.') - 1) . "|" . line('$') . "|" . getline(line('.') + 1))[-1] . "Z\rW"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'bab', 'éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/a/\=add(g:log, line('.') . ':' . col('.')) == [] ? ['p', 'q'] : ['p', 'q']/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'a', 'bab', 'bab', 'ba'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! %s/x\na/X\rY/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', '', 'aa b', 'éa'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! s/a*\nb/X/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', ''])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/b\nb/X/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/^/\=add(g:log, string(getline(1, '$')) . "|" . getline(line('.') - 1) . "|" . getline(line('.') + 1))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'bab', 'xax', 'bab', 'xax'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 5,$s/a\n/\=add(g:log, submatch(0))[-1] . "\n"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'aa b', 'éa', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 2,$s/x\na/\=add(g:log, line('$') . "|" . getline(line('.') + 1) . "|" . line('.') . ':' . col('.')) == [] ? ['p', 'q'] : ['p', 'q']/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'ab', '', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,1s/[ab]\n/X\rY/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'bab', 'bab', 'bab', 'éa'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! s/a./\=add(g:log, getline(line('.') + 1) . "|" . line('.') . ':' . col('.'))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,1s/a.//
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'ba', 'b', 'aa b', 'b'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! 1,$s/$/\=add(g:log, getline(line('.') - 1) . "|" . line('$'))[-1] . "\n"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'ba', 'ba', ''])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 3,$s/\nb/\=add(g:log, submatch(0) . "|" . line('$') . "|" . getline(line('.') + 1)) == [] ? ['p', 'q'] : ['p', 'q']/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/\n/\=add(g:log, getline(line('.') + 1) . "|" . getline(line('.') - 1))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'bab', 'ab', 'ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/b$/\=add(g:log, submatch(0))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'ba', 'b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 2,$s/b\nb//g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'xax', 'aa b', 'xax', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a/\=add(g:log, string(getline(1, '$')) . "|" . submatch(0))[-1] . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', '', 'aa b', 'bab', 'xax'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! 5,$s/b/\=add(g:log, line('$') . "|" . string(getline(1, '$')) . "|" . line('.') . ':' . col('.'))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', '', 'ba'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! s/\nb/\=add(g:log, getline(line('.') - 1) . "|" . string(getline(1, '$')) . "|" . getline('.'))[-1] . "\r"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/$//n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'bab', 'éa', 'b', 'a'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! s/a\n/X/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, line('.') . ':' . col('.'))[-1]/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/b$/X/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/^/\=add(g:log, getline(line('.') + 1) . "|" . line('$'))[-1] . "Z\rW"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'éa', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, getline(line('.') - 1) . "|" . getline(line('.') + 1))[-1] . "Z\rW"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'a', 'ab', 'ab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! s/^/\=add(g:log, line('.') . ':' . col('.'))[-1] . "\n"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/\nb/X\rY/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'éa', 'ba'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/$/\=add(g:log, line('.') . ':' . col('.'))[-1] . "Z\rW"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/x\na/\=add(g:log, line('$') . "|" . getline('.')) == [] ? ['p', 'q'] : ['p', 'q']/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b$/\=add(g:log, getline('.'))[-1]/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a*\nb//
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'ab', 'b', 'bab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! s/b/X\rY/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 2,$s/a./X\rY/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'xax', 'a', 'éa', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,5s/\nb/\=add(g:log, submatch(0))[-1] . "\r"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'b', 'aa b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 1,1s/b/\=add(g:log, line('.') . ':' . col('.'))[-1] . "\r"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'ba', 'bab', 'aa b', 'aa b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/b\nb/\=add(g:log, line('.') . ':' . col('.') . "|" . getline('.') . "|" . getline(line('.') - 1)) == [] ? ['p', 'q'] : ['p', 'q']/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'éa', 'bab', 'éa', 'éa'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! 1,1s/$/\=add(g:log, getline('.'))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'aa b', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/a./\=add(g:log, line('$') . "|" . getline(line('.') - 1))[-1] . "Z\rW"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', ''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/x\na/\=add(g:log, line('$') . "|" . line('.') . ':' . col('.') . "|" . string(getline(1, '$')))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a*\nb/X\rY/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', '', 'éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/\n/\=add(g:log, getline('.') . "|" . getline(line('.') + 1) . "|" . line('.') . ':' . col('.'))[-1] . "\r"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'b', 'éa', 'xax', 'ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 5,$s/x\na/X\rY/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'bab', 'b', 'aa b', 'b'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! 1,3s/a*\nb/\=add(g:log, line('$') . "|" . submatch(0))[-1] . "\n"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'bab', 'a'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 1,1s/\nb/X\rY/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'aa b', 'ba', 'ba', 'bab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, getline(line('.') + 1))[-1] . "\r"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'ba', 'éa', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/[ab]\n/\=add(g:log, getline('.'))[-1] . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'ba', 'bab', 'b', 'bab'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! s/b$/\=add(g:log, getline('.') . "|" . string(getline(1, '$')))[-1] . "\n"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'xax', 'a', ''])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/a\n/\=add(g:log, getline(line('.') + 1))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/^/\=add(g:log, getline(line('.') - 1) . "|" . line('.') . ':' . col('.')) == [] ? ['p', 'q'] : ['p', 'q']/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'xax', 'bab', 'bab', 'a'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! %s/[ab]\n/\=add(g:log, line('.') . ':' . col('.') . "|" . string(getline(1, '$')))[-1] . "\n"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'xax', 'éa', 'xax'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 1,2s/a\n/\=add(g:log, getline(line('.') + 1) . "|" . string(getline(1, '$')))[-1] . "Z\rW"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'aa b', 'éa', 'xax', 'ab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/a./X\rY/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/a\n/\=add(g:log, line('$') . "|" . line('.') . ':' . col('.') . "|" . submatch(0))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'éa', 'bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/b\nb/\=add(g:log, getline(line('.') + 1) . "|" . getline('.') . "|" . getline(line('.') - 1))[-1]/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'b', 'a', 'ab', 'b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! s/$/X/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/b$/\=add(g:log, getline('.') . "|" . line('$') . "|" . string(getline(1, '$'))) == [] ? ['p', 'q'] : ['p', 'q']/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'ab', 'bab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/x\na/\=add(g:log, string(getline(1, '$')) . "|" . submatch(0))[-1] . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ab', 'xax', 'aa b', 'aa b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 1,2s/a\n/X/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'bab', 'b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a/\=add(g:log, getline(line('.') - 1) . "|" . string(getline(1, '$'))) == [] ? ['p', 'q'] : ['p', 'q']/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'ab', 'b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/$/\=add(g:log, submatch(0) . "|" . getline(line('.') - 1) . "|" . getline(line('.') + 1))[-1]/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'ba', 'b', 'ba', 'bab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/\n/X/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'b', 'ab', 'bab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/\nb/\=add(g:log, string(getline(1, '$')) . "|" . line('.') . ':' . col('.')) == [] ? ['p', 'q'] : ['p', 'q']/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'b', 'ab', 'bab', 'éa'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 1,1s/a*\nb/\=add(g:log, string(getline(1, '$')))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'a', 'a'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/a./\=add(g:log, getline('.') . "|" . getline(line('.') - 1) . "|" . string(getline(1, '$'))) == [] ? ['p', 'q'] : ['p', 'q']/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'b', 'ab', 'a', 'ba'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/b$/\=add(g:log, line('$') . "|" . string(getline(1, '$')))[-1] . "\n"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'éa', 'ab', 'xax'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/[ab]\n/\=add(g:log, line('$'))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'aa b', 'éa', '', ''])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/b/\=add(g:log, string(getline(1, '$')))[-1] . "\r"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'ba', 'ba'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 2,$s/^/X\rY/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a\n/\=add(g:log, line('.') . ':' . col('.') . "|" . getline(line('.') + 1) . "|" . getline('.'))[-1] . "\n"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'xax', '', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 2,$s/$/\=add(g:log, getline(line('.') + 1) . "|" . string(getline(1, '$'))) == [] ? ['p', 'q'] : ['p', 'q']/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'ba', 'b', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/x\na/X/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, submatch(0) . "|" . line('.') . ':' . col('.') . "|" . getline(line('.') - 1))[-1]/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ab', 'b', '', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a\n/\=add(g:log, submatch(0))[-1] . "Z\rW"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/\nb/\=add(g:log, string(getline(1, '$')) . "|" . getline('.') . "|" . line('$')) == [] ? ['p', 'q'] : ['p', 'q']/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b/\=add(g:log, line('.') . ':' . col('.') . "|" . string(getline(1, '$')) . "|" . getline(line('.') + 1))[-1]/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b\nb/\=add(g:log, getline('.') . "|" . line('$') . "|" . getline(line('.') - 1))[-1] . "Z\rW"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'ba', 'ba', '', 'éa'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 1,3s/b\nb/\=add(g:log, submatch(0) . "|" . getline('.')) == [] ? ['p', 'q'] : ['p', 'q']/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'bab', 'bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/b\nb/\=add(g:log, line('.') . ':' . col('.') . "|" . getline('.'))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/x\na/\=add(g:log, line('$'))[-1] . "\n"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/a\n/\=add(g:log, getline(line('.') + 1) . "|" . string(getline(1, '$')))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'xax', '', 'ba', 'a'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! %s/b\nb/X\rY/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'b', 'bab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/\n/\=add(g:log, line('$') . "|" . line('.') . ':' . col('.') . "|" . submatch(0))[-1] . "\r"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'ab', 'aa b', 'a', 'a'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/a*\nb/\=add(g:log, line('$') . "|" . getline('.') . "|" . string(getline(1, '$')))[-1] . "Z\rW"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a\n/\=add(g:log, submatch(0))[-1] . "Z\rW"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'bab', 'ab', 'a', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 4,$s/\nb/\=add(g:log, getline(line('.') - 1) . "|" . getline(line('.') + 1))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'ab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/[ab]\n/\=add(g:log, submatch(0) . "|" . string(getline(1, '$')))[-1] . "Z\rW"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,$s/a*\nb/\=add(g:log, getline('.'))[-1] . "Z\rW"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', '', '', 'aa b', 'xax'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! 1,1s/$/\=add(g:log, getline('.'))[-1] . "\r"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'ba', 'xax', 'ba', 'b'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! s/x\na/\=add(g:log, getline(line('.') + 1) . "|" . line('.') . ':' . col('.'))[-1] . "Z\rW"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/b\nb/\=add(g:log, line('$') . "|" . getline(line('.') - 1) . "|" . line('.') . ':' . col('.'))[-1] . "Z\rW"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'b', 'ab', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/a/\=add(g:log, getline(line('.') - 1) . "|" . line('$'))[-1]/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'b', 'éa', 'aa b'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! s/\nb/X/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'ba', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/$/\=add(g:log, string(getline(1, '$')))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'b', 'bab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/x\na//ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', '', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,1s/b\nb/X\rY/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'a', 'ab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/[ab]\n/\=add(g:log, getline(line('.') - 1))[-1] . "\n"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/^/\=add(g:log, getline('.') . "|" . line('$') . "|" . string(getline(1, '$')))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/[ab]\n//g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, [''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/a./\=add(g:log, getline('.'))[-1] . "\n"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'aa b', 'ba', 'xax', ''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/x\na/X/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'aa b', 'aa b', 'xax', 'ba'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! 1,4s/\n/\=add(g:log, string(getline(1, '$')) . "|" . line('$') . "|" . submatch(0))[-1] . "\n"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'a', 'bab', 'b'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! s/b\nb/\=add(g:log, line('.') . ':' . col('.') . "|" . line('$'))[-1]/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'b', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, submatch(0) . "|" . getline(line('.') + 1))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/a./\=add(g:log, getline(line('.') - 1))[-1] . "\r"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/b//e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'bab', 'bab', 'ba', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,$s/\nb/\=add(g:log, line('$'))[-1]/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/\n/\=add(g:log, string(getline(1, '$'))) == [] ? ['p', 'q'] : ['p', 'q']/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'a', 'ab', 'aa b'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! s/^/\=add(g:log, line('.') . ':' . col('.') . "|" . line('$') . "|" . getline(line('.') - 1))[-1] . "Z\rW"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/a./\=add(g:log, submatch(0))[-1] . "Z\rW"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', '', 'ab', 'xax'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! s/x\na/X/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/a/\=add(g:log, line('$'))[-1]/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'bab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/x\na//gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/$/X/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'bab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a./X/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'xax', 'éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/\n//ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, [''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b\nb/\=add(g:log, line('.') . ':' . col('.') . "|" . string(getline(1, '$')) . "|" . getline(line('.') - 1))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ba', 'xax', 'ba'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, string(getline(1, '$')) . "|" . line('.') . ':' . col('.') . "|" . getline('.'))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'bab', 'aa b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 2,$s/a./\=add(g:log, getline(line('.') - 1) . "|" . submatch(0))[-1] . "\n"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/a\n/\=add(g:log, submatch(0))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a\n/\=add(g:log, string(getline(1, '$')) . "|" . getline(line('.') - 1))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'ba', 'a'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/\nb/\=add(g:log, getline(line('.') - 1) . "|" . line('.') . ':' . col('.') . "|" . getline('.'))[-1] . "\n"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/\nb/\=add(g:log, line('.') . ':' . col('.') . "|" . getline('.') . "|" . getline(line('.') + 1))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, [''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/b\nb/\=add(g:log, getline('.'))[-1] . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, line('.') . ':' . col('.'))[-1] . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'éa', 'a', 'b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/$/X/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/a\n/\=add(g:log, string(getline(1, '$'))) == [] ? ['p', 'q'] : ['p', 'q']/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'aa b', 'a', 'ab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/\n/X/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'aa b', 'xax', 'éa', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/^/\=add(g:log, string(getline(1, '$')) . "|" . getline(line('.') - 1) . "|" . line('.') . ':' . col('.'))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'bab', 'bab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/[ab]\n/\=add(g:log, getline(line('.') - 1) . "|" . line('.') . ':' . col('.') . "|" . string(getline(1, '$')))[-1] . "\n"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/a./X/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', '', 'ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/[ab]\n//g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/\nb/\=add(g:log, line('$')) == [] ? ['p', 'q'] : ['p', 'q']/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'b', 'éa', 'a'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! s/x\na/\=add(g:log, getline(line('.') + 1) . "|" . getline('.')) == [] ? ['p', 'q'] : ['p', 'q']/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a./\=add(g:log, getline(line('.') + 1))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/a/\=add(g:log, getline('.') . "|" . line('$') . "|" . submatch(0))[-1] . "\n"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'a', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,3s/$/\=add(g:log, getline(line('.') - 1) . "|" . getline('.') . "|" . line('$')) == [] ? ['p', 'q'] : ['p', 'q']/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'bab', 'a', 'b', 'b'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! %s/b\nb/\=add(g:log, line('.') . ':' . col('.') . "|" . getline(line('.') - 1) . "|" . submatch(0))[-1] . "\n"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/\nb/X\rY/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'a', 'éa', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/\nb/\=add(g:log, getline(line('.') + 1) . "|" . submatch(0))[-1] . "\r"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'a', 'ab', 'b', 'ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a./\=add(g:log, submatch(0) . "|" . getline(line('.') - 1))[-1] . "\n"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'éa', 'bab', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,$s/[ab]\n/\=add(g:log, submatch(0) . "|" . getline(line('.') + 1) . "|" . line('$')) == [] ? ['p', 'q'] : ['p', 'q']/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'aa b', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,$s/x\na/X/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'bab', 'ba', 'ab', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/[ab]\n/X\rY/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'éa', 'xax', 'b'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 3,$s/b/\=add(g:log, line('$') . "|" . string(getline(1, '$')) . "|" . getline(line('.') - 1)) == [] ? ['p', 'q'] : ['p', 'q']/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'ba', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, getline('.') . "|" . line('.') . ':' . col('.') . "|" . getline(line('.') - 1))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'aa b', 'aa b', 'aa b'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! s/x\na/\=add(g:log, getline(line('.') - 1))[-1] . "\n"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, getline(line('.') - 1) . "|" . getline(line('.') + 1) . "|" . getline('.')) == [] ? ['p', 'q'] : ['p', 'q']/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'aa b', 'xax', 'ba'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/a\n/\=add(g:log, getline(line('.') + 1) . "|" . getline(line('.') - 1))[-1] . "Z\rW"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a\n/\=add(g:log, line('$') . "|" . submatch(0))[-1]/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'a', 'ab', 'aa b', 'a'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! 4,$s/\n/X\rY/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b$/\=add(g:log, getline(line('.') + 1) . "|" . line('.') . ':' . col('.'))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'ab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/b$/\=add(g:log, getline('.') . "|" . line('.') . ':' . col('.') . "|" . string(getline(1, '$')))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b$/\=add(g:log, getline(line('.') - 1) . "|" . string(getline(1, '$')))[-1] . "\r"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'aa b', 'b', ''])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, getline('.')) == [] ? ['p', 'q'] : ['p', 'q']/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'ab', 'a', 'b', 'ab'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! %s/a/\=add(g:log, string(getline(1, '$'))) == [] ? ['p', 'q'] : ['p', 'q']/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'b', 'éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/a\n/\=add(g:log, getline(line('.') - 1))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a\n/\=add(g:log, getline(line('.') - 1))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'ba', 'xax', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/\nb/\=add(g:log, string(getline(1, '$')) . "|" . getline(line('.') + 1) . "|" . line('$'))[-1] . "Z\rW"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'éa', 'aa b', 'éa', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/b/X/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'ab', 'b', 'ba', ''])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! %s/b/\=add(g:log, getline(line('.') + 1) . "|" . line('$') . "|" . getline(line('.') - 1))[-1] . "\n"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/x\na/\=add(g:log, submatch(0) . "|" . getline(line('.') + 1))[-1] . "\n"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'éa', 'éa', 'bab', 'a'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 1,4s/$/X/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b\nb/\=add(g:log, line('$'))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'aa b', 'b', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/a\n/X\rY/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'xax', 'xax', 'aa b', 'éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/b//gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/\nb/\=add(g:log, getline('.') . "|" . submatch(0) . "|" . string(getline(1, '$')))[-1]/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'bab', ''])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/b/\=add(g:log, getline(line('.') + 1))[-1] . "Z\rW"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'xax', 'a', ''])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,$s/a./\=add(g:log, getline(line('.') - 1) . "|" . line('$'))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/b/\=add(g:log, getline(line('.') - 1))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/a*\nb/\=add(g:log, submatch(0) . "|" . string(getline(1, '$')))[-1] . "\r"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/a./\=add(g:log, getline('.'))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', '', 'b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 1,$s/$/\=add(g:log, line('.') . ':' . col('.') . "|" . getline('.') . "|" . getline(line('.') + 1))[-1] . "\r"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ba', 'b', 'ba', 'ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, getline(line('.') - 1))[-1] . "\n"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/x\na/\=add(g:log, line('$')) == [] ? ['p', 'q'] : ['p', 'q']/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/a*\nb/X/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'éa', 'a', 'b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 2,$s/^//n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'bab', 'ab', 'aa b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/a./\=add(g:log, getline(line('.') - 1) . "|" . submatch(0) . "|" . string(getline(1, '$')))[-1]/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'aa b', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, submatch(0) . "|" . string(getline(1, '$')) . "|" . getline('.'))[-1] . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'bab', 'ab', 'éa', 'bab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, line('.') . ':' . col('.'))[-1] . "\r"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/$/\=add(g:log, getline('.') . "|" . getline(line('.') + 1))[-1]/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a./X\rY/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/[ab]\n/\=add(g:log, getline(line('.') - 1))[-1]/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'aa b', 'bab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 1,$s/b\nb/\=add(g:log, getline('.'))[-1]/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', '', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, line('$') . "|" . string(getline(1, '$')) . "|" . line('.') . ':' . col('.'))[-1] . "\n"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'éa', 'a', 'b', 'ab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, line('$') . "|" . line('.') . ':' . col('.'))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'b', 'bab', 'aa b'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 1,4s/b\nb/X\rY/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a/X\rY/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'ab', 'a', 'b', 'ba'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 1,3s/\nb/\=add(g:log, getline('.'))[-1]/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'ab', 'bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,3s/\n/X/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'ab', 'a', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a/\=add(g:log, line('$'))[-1] . "\n"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'xax', 'a', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 4,$s/\nb/\=add(g:log, getline('.') . "|" . getline(line('.') + 1) . "|" . getline(line('.') - 1))[-1] . "\n"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'a', 'aa b', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 4,$s/a/\=add(g:log, string(getline(1, '$'))) == [] ? ['p', 'q'] : ['p', 'q']/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'b', 'xax', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, getline('.') . "|" . getline(line('.') + 1) . "|" . getline(line('.') - 1)) == [] ? ['p', 'q'] : ['p', 'q']/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ab', 'b', 'bab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,1s/b/\=add(g:log, getline(line('.') - 1)) == [] ? ['p', 'q'] : ['p', 'q']/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 2,$s/a\n/\=add(g:log, getline(line('.') + 1) . "|" . string(getline(1, '$')) . "|" . line('.') . ':' . col('.'))[-1] . "Z\rW"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/a/\=add(g:log, line('$'))[-1] . "\n"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/$/X/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 2,$s/a/X\rY/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'éa', ''])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 3,$s/a/\=add(g:log, line('$') . "|" . getline(line('.') + 1))[-1] . "\r"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/[ab]\n/\=add(g:log, submatch(0))[-1] . "Z\rW"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'éa', 'bab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 1,2s/$/\=add(g:log, getline(line('.') - 1) . "|" . getline('.'))[-1] . "\r"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'bab', 'ab', 'xax', 'bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,3s/b$/\=add(g:log, getline(line('.') + 1) . "|" . line('.') . ':' . col('.'))[-1]/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/^/\=add(g:log, line('$') . "|" . string(getline(1, '$'))) == [] ? ['p', 'q'] : ['p', 'q']/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/a/\=add(g:log, getline(line('.') + 1) . "|" . line('.') . ':' . col('.') . "|" . getline(line('.') - 1))[-1] . "\r"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', '', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 2,$s/\nb/\=add(g:log, getline(line('.') - 1) . "|" . getline('.') . "|" . string(getline(1, '$')))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'aa b', 'a', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,$s/a./\=add(g:log, getline('.') . "|" . getline(line('.') - 1) . "|" . line('$'))[-1] . "Z\rW"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'a'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 2,$s/b$/X\rY/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/[ab]\n/\=add(g:log, getline(line('.') + 1) . "|" . getline(line('.') - 1))[-1]/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a\n/\=add(g:log, getline(line('.') - 1))[-1]/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'bab', 'bab', 'b', 'ba'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! %s/b/\=add(g:log, string(getline(1, '$'))) == [] ? ['p', 'q'] : ['p', 'q']/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a*\nb//
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'éa', 'xax', 'ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/^/\=add(g:log, line('$') . "|" . getline(line('.') + 1) . "|" . getline(line('.') - 1))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,1s/b$/\=add(g:log, string(getline(1, '$')) . "|" . getline(line('.') - 1))[-1] . "Z\rW"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/\nb/\=add(g:log, getline(line('.') + 1))[-1] . "\n"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'ba', 'bab', 'ba', 'éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/b$/\=add(g:log, getline(line('.') - 1) . "|" . line('.') . ':' . col('.'))[-1] . "\r"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a\n/\=add(g:log, line('.') . ':' . col('.'))[-1]/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/a/\=add(g:log, line('.') . ':' . col('.'))[-1] . "\n"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/a\n/\=add(g:log, submatch(0) . "|" . line('.') . ':' . col('.') . "|" . string(getline(1, '$')))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/b/\=add(g:log, line('$') . "|" . submatch(0))[-1] . "\r"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,$s/\nb/X/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'aa b', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/\nb//g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'xax', 'bab', 'ab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/\nb/X\rY/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/a./X/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'xax', 'éa', 'b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, getline(line('.') - 1) . "|" . string(getline(1, '$')))[-1] . "\r"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'ab', '', 'bab', 'éa'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! s/a./\=add(g:log, submatch(0))[-1]/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/b$/\=add(g:log, getline(line('.') + 1))[-1] . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'ba', 'bab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 3,$s/a./\=add(g:log, line('$'))[-1] . "\n"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/x\na/\=add(g:log, submatch(0))[-1] . "Z\rW"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ab', 'xax', 'ba'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 2,$s/a\n/\=add(g:log, line('.') . ':' . col('.') . "|" . getline(line('.') + 1)) == [] ? ['p', 'q'] : ['p', 'q']/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a./\=add(g:log, submatch(0) . "|" . string(getline(1, '$')))[-1] . "Z\rW"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'b', 'aa b', ''])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 3,$s/b\nb/\=add(g:log, getline(line('.') - 1) . "|" . getline('.'))[-1] . "\r"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 2,$s/a*\nb/X\rY/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'ab', 'ba', 'xax', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/a\n/X/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'éa', 'ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/a\n/\=add(g:log, submatch(0))[-1] . "\n"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/[ab]\n/\=add(g:log, line('.') . ':' . col('.') . "|" . getline('.'))[-1] . "\r"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'b', 'xax', 'aa b', 'ba'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 2,$s/a*\nb/\=add(g:log, submatch(0)) == [] ? ['p', 'q'] : ['p', 'q']/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'ab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/b\nb/X/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/\n/\=add(g:log, line('$'))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'bab', 'a'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/x\na/\=add(g:log, string(getline(1, '$')) . "|" . line('$') . "|" . getline(line('.') + 1))[-1] . "Z\rW"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a*\nb/X/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'aa b', 'bab', '', 'b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! s/x\na/\=add(g:log, getline(line('.') - 1) . "|" . string(getline(1, '$')) . "|" . getline('.')) == [] ? ['p', 'q'] : ['p', 'q']/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'b', '', '', 'b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/a*\nb//
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'ba', 'bab', 'bab', ''])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, string(getline(1, '$')))[-1] . "\n"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'aa b', ''])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/b\nb/\=add(g:log, submatch(0))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/b\nb/\=add(g:log, line('.') . ':' . col('.') . "|" . getline(line('.') - 1))[-1] . "\r"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ba', 'aa b', 'éa'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! s/a./X\rY/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ba', 'xax', 'ba', 'ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/^//gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'b', 'éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/a./\=add(g:log, getline('.') . "|" . line('.') . ':' . col('.') . "|" . line('$'))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/\nb/\=add(g:log, line('.') . ':' . col('.'))[-1] . "\r"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'a'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/x\na/\=add(g:log, submatch(0))[-1]/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'éa', 'a', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a./\=add(g:log, getline('.') . "|" . submatch(0) . "|" . string(getline(1, '$')))[-1] . "Z\rW"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'xax', 'aa b', 'xax', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 2,$s/\nb/\=add(g:log, submatch(0) . "|" . line('$'))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a./\=add(g:log, string(getline(1, '$')) . "|" . line('$'))[-1] . "\n"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/$/X\rY/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'a', '', 'bab', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,4s/a*\nb/\=add(g:log, string(getline(1, '$')))[-1] . "\r"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'ab', 'bab', 'bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 4,$s/x\na//g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'ab', 'b', 'éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/[ab]\n/\=add(g:log, getline(line('.') + 1) . "|" . submatch(0) . "|" . getline('.'))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a\n/\=add(g:log, getline(line('.') - 1))[-1] . "Z\rW"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'xax', 'ba', 'éa', 'aa b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/\n//
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'b', ''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/a./\=add(g:log, submatch(0))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'éa', 'b', 'xax', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/b$/\=add(g:log, string(getline(1, '$')) . "|" . submatch(0))[-1] . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'xax', 'ba', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/a/\=add(g:log, line('.') . ':' . col('.') . "|" . submatch(0) . "|" . getline(line('.') + 1))[-1] . "\n"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'aa b', 'aa b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, getline(line('.') + 1) . "|" . getline(line('.') - 1) . "|" . line('.') . ':' . col('.'))[-1] . "\r"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', '', 'ab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/a\n/\=add(g:log, line('.') . ':' . col('.') . "|" . getline(line('.') + 1))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/x\na/\=add(g:log, submatch(0))[-1] . "\n"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', '', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, getline('.') . "|" . line('$')) == [] ? ['p', 'q'] : ['p', 'q']/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'a'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/x\na/\=add(g:log, getline(line('.') - 1) . "|" . submatch(0) . "|" . string(getline(1, '$')))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b$/\=add(g:log, getline(line('.') + 1) . "|" . getline(line('.') - 1))[-1] . "\n"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b\nb/\=add(g:log, line('.') . ':' . col('.'))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,1s/a./X\rY/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/a./\=add(g:log, line('$') . "|" . getline(line('.') + 1) . "|" . line('.') . ':' . col('.'))[-1] . "\n"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 2,$s/a\n/\=add(g:log, getline('.') . "|" . line('.') . ':' . col('.'))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'aa b', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/^/\=add(g:log, getline(line('.') + 1))[-1] . "\r"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'éa', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a/\=add(g:log, getline(line('.') - 1)) == [] ? ['p', 'q'] : ['p', 'q']/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'ab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, string(getline(1, '$')) . "|" . line('$') . "|" . getline(line('.') + 1))[-1] . "Z\rW"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'a', 'éa', 'aa b'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 1,1s/\nb/\=add(g:log, getline('.') . "|" . string(getline(1, '$'))) == [] ? ['p', 'q'] : ['p', 'q']/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'aa b', 'b', 'b'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! %s/a\n/\=add(g:log, getline('.') . "|" . submatch(0)) == [] ? ['p', 'q'] : ['p', 'q']/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'a', '', 'ab', ''])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/\nb/X\rY/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'a', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/b\nb/\=add(g:log, line('.') . ':' . col('.') . "|" . string(getline(1, '$')) . "|" . getline(line('.') + 1))[-1]/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'ba', 'bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a./X/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/\n/\=add(g:log, getline(line('.') - 1))[-1] . "\r"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', '', 'éa', 'ba', 'xax'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 1,3s/b$/\=add(g:log, getline('.') . "|" . string(getline(1, '$')))[-1] . "\r"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,$s/b$/\=add(g:log, getline(line('.') - 1))[-1] . "\r"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, line('.') . ':' . col('.') . "|" . string(getline(1, '$')))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'b', 'a', 'xax'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 1,1s/\nb/\=add(g:log, submatch(0))[-1] . "Z\rW"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'éa', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/a/\=add(g:log, getline(line('.') + 1) . "|" . string(getline(1, '$')))[-1] . "\r"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/b\nb/\=add(g:log, line('.') . ':' . col('.') . "|" . submatch(0))[-1] . "\r"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'b', 'aa b', '', 'a'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! %s/a\n/X/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', '', 'bab', 'ba', 'bab'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! 2,$s/a/\=add(g:log, string(getline(1, '$')) . "|" . submatch(0))[-1] . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/b/\=add(g:log, line('.') . ':' . col('.'))[-1] . "\r"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/a./\=add(g:log, string(getline(1, '$')) . "|" . getline('.') . "|" . getline(line('.') - 1)) == [] ? ['p', 'q'] : ['p', 'q']/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'b', 'xax', 'ab', 'a'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 3,$s/a\n/\=add(g:log, getline(line('.') - 1))[-1]/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/a*\nb/\=add(g:log, submatch(0) . "|" . line('.') . ':' . col('.'))[-1] . "Z\rW"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/x\na/\=add(g:log, submatch(0) . "|" . getline('.'))[-1] . "\r"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'aa b', '', 'ab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 4,$s/a\n/\=add(g:log, line('$') . "|" . line('.') . ':' . col('.') . "|" . getline(line('.') + 1))[-1] . "\n"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/^/\=add(g:log, getline(line('.') - 1) . "|" . line('.') . ':' . col('.'))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/a\n/\=add(g:log, line('$') . "|" . line('.') . ':' . col('.') . "|" . getline(line('.') + 1))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'b', 'b', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a./X/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'xax', 'éa', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,4s/\nb/\=add(g:log, line('$') . "|" . string(getline(1, '$')) . "|" . getline(line('.') + 1))[-1] . "\n"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b\nb/\=add(g:log, getline(line('.') + 1))[-1] . "\n"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'a', 'bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 3,$s/x\na/\=add(g:log, getline('.') . "|" . line('$')) == [] ? ['p', 'q'] : ['p', 'q']/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'xax', 'xax', 'ab', 'ab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 1,2s/a*\nb/\=add(g:log, line('.') . ':' . col('.') . "|" . getline('.'))[-1] . "\n"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'a', 'ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/b/\=add(g:log, line('$') . "|" . line('.') . ':' . col('.'))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', ''])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/\n/\=add(g:log, getline(line('.') - 1)) == [] ? ['p', 'q'] : ['p', 'q']/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'éa', 'ab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 1,1s/a/X\rY/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'éa', '', 'xax', 'a'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b\nb/\=add(g:log, line('$'))[-1] . "Z\rW"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, [''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/x\na/\=add(g:log, getline(line('.') - 1))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'bab', 'a', 'bab', 'b'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! %s/b/X\rY/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b$/\=add(g:log, getline(line('.') + 1))[-1] . "Z\rW"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', '', 'a', 'ba', ''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b$/\=add(g:log, submatch(0))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, [''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/^/\=add(g:log, string(getline(1, '$')) . "|" . line('$')) == [] ? ['p', 'q'] : ['p', 'q']/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', '', 'bab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/a\n/X/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, string(getline(1, '$')))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'ab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,$s/$/\=add(g:log, submatch(0) . "|" . string(getline(1, '$')))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, getline(line('.') + 1) . "|" . submatch(0) . "|" . line('$'))[-1] . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/[ab]\n/\=add(g:log, submatch(0) . "|" . getline(line('.') - 1) . "|" . string(getline(1, '$')))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'bab', 'ab', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/[ab]\n/\=add(g:log, getline(line('.') + 1) . "|" . string(getline(1, '$')) . "|" . submatch(0))[-1] . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'ab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/^/\=add(g:log, line('.') . ':' . col('.') . "|" . line('$') . "|" . getline('.'))[-1] . "\n"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'xax', 'bab', '', 'bab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 2,$s/x\na/\=add(g:log, getline('.'))[-1] . "\r"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'éa', 'b', 'éa'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! %s/\nb/\=add(g:log, submatch(0) . "|" . string(getline(1, '$')) . "|" . getline(line('.') - 1))[-1] . "\n"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'bab', 'ab', 'bab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/b\nb/\=add(g:log, getline('.'))[-1] . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'b', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/b/\=add(g:log, getline(line('.') - 1) . "|" . string(getline(1, '$')))[-1]/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'bab', 'éa', 'b', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/\nb/\=add(g:log, line('$') . "|" . string(getline(1, '$')) . "|" . getline(line('.') - 1))[-1] . "\n"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/b/\=add(g:log, getline(line('.') - 1) . "|" . getline(line('.') + 1))[-1] . "\n"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'a', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/b$//n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'a', 'éa'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/a\n/\=add(g:log, getline(line('.') - 1))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'a', 'ba', 'ba', 'bab'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 5,$s/b\nb/\=add(g:log, line('.') . ':' . col('.') . "|" . getline(line('.') - 1))[-1] . "\n"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b\nb/X\rY/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'éa', 'b', 'a'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! %s/[ab]\n/\=add(g:log, getline(line('.') + 1) . "|" . getline(line('.') - 1) . "|" . string(getline(1, '$')))[-1] . "\n"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, [''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/a/\=add(g:log, getline(line('.') - 1))[-1] . "\n"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'xax', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,1s/a/\=add(g:log, line('$')) == [] ? ['p', 'q'] : ['p', 'q']/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'ba', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/b\nb/\=add(g:log, line('.') . ':' . col('.') . "|" . submatch(0))[-1] . "\n"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, getline(line('.') + 1))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'ab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 2,$s/x\na/X/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/b/\=add(g:log, getline('.'))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'aa b', 'éa', 'b'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 1,1s/b/\=add(g:log, getline(line('.') + 1))[-1]/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b$/X\rY/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'aa b', 'ba', 'ba', 'xax'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 4,$s/^/\=add(g:log, getline(line('.') + 1) . "|" . line('$'))[-1] . "Z\rW"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'ba', 'xax', 'aa b', 'bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, submatch(0))[-1]/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/$/\=add(g:log, line('.') . ':' . col('.') . "|" . getline(line('.') + 1) . "|" . line('$'))[-1] . "Z\rW"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/a\n//g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'a', '', '', 'ab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/\n/X\rY/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'ab', 'b', 'aa b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! s/b/\=add(g:log, line('$'))[-1] . "\n"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'xax', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/^/X/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'xax', 'ab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! 3,$s/$/\=add(g:log, getline('.'))[-1]/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, line('.') . ':' . col('.'))[-1] . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', '', 'ab', 'bab', 'éa'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! s/a\n/\=add(g:log, getline(line('.') - 1))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'éa', 'ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/a*\nb/\=add(g:log, line('.') . ':' . col('.'))[-1] . "Z\rW"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'bab', 'ba', 'a'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/$/\=add(g:log, getline(line('.') - 1))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/[ab]\n/\=add(g:log, getline('.') . "|" . submatch(0) . "|" . string(getline(1, '$')))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'ab', 'éa', 'b'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! 1,2s/$/\=add(g:log, line('$') . "|" . line('.') . ':' . col('.') . "|" . getline('.'))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/b/\=add(g:log, getline(line('.') + 1) . "|" . getline(line('.') - 1) . "|" . line('.') . ':' . col('.'))[-1]/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'ab', 'aa b', 'a', 'ab'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! %s/a/\=add(g:log, getline(line('.') - 1) . "|" . getline(line('.') + 1) . "|" . line('$')) == [] ? ['p', 'q'] : ['p', 'q']/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, [''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a\n/\=add(g:log, getline('.') . "|" . getline(line('.') + 1))[-1] . "\n"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, line('$'))[-1] . "Z\rW"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'bab', 'xax', 'a', 'ba'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, line('.') . ':' . col('.') . "|" . getline(line('.') + 1))[-1]/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'éa', 'ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 3,$s/b/\=add(g:log, string(getline(1, '$')) . "|" . getline(line('.') + 1))[-1]/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', '', 'ab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=add(g:log, getline('.') . "|" . submatch(0) . "|" . getline(line('.') - 1))[-1] . "\n"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,$s/b$/\=add(g:log, submatch(0) . "|" . getline('.') . "|" . getline(line('.') - 1))[-1] . "\r"/n
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/\n/\=add(g:log, getline('.') . "|" . getline(line('.') + 1))[-1]/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'ba', 'a', 'ba'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/$/\=add(g:log, line('$') . "|" . getline('.') . "|" . string(getline(1, '$')))[-1] . "\n"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'ab', 'b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/a./\=add(g:log, getline(line('.') + 1)) == [] ? ['p', 'q'] : ['p', 'q']/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/^/X\rY/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'aa b', 'bab', '', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,4s/a\n/X\rY/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, [''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/^/\=add(g:log, string(getline(1, '$')) . "|" . getline(line('.') + 1) . "|" . getline('.'))[-1] . "\r"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, [''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/[ab]\n/\=add(g:log, line('$') . "|" . getline(line('.') + 1))[-1] . "\n"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'a', 'bab', 'ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a./\=add(g:log, string(getline(1, '$')) . "|" . getline(line('.') + 1))[-1] . "\r"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! 1,1s/\n/\=add(g:log, getline(line('.') + 1))[-1] . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/$/X\rY/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
function! Run()
  %s/x\na/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? nosuch : 'Y' . "\r"/g
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'éa', 'xax'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
try | %s/^/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? [1, [2]] : 'Y'/g | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'xax', 'ab', 'xax', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? nosuch : 'Y'/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'ab', 'a', 'éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run()
  %s/a\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? [1, [2]] : 'Y' . "Z\rW"/gn
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'xax', 'xax'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
function! Run()
  %s/a*\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? nosuch : 'Y' . "\r"/ge
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
try | %s/a/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? 1 + : 'Y' . "Z\rW"/g | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'ba', 'éa'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! s/b/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? nosuch . toupper('x') : 'Y'/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'ba', 'ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run() abort
  %s/^/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? [{}][0] . line('.') : 'Y'/
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'b', 'bab', 'b', 'ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
s/a\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? {'a': 1} : 'Y' . "\r"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'ab', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
function! Run() abort
  %s/a*\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? {'a': 1} : 'Y' . "Z\rW"/n
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'éa', 'aa b', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
%s/a./\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? nosuch : 'Y'/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'ba', 'b', 'xax', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
function! Run()
  s/a/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? {'a': 1} : 'Y' . "\r"/g
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
try | %s/\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? nosuch . toupper('x') : 'Y' . "\r"/ | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', '', 'ab', 'éa'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
try | %s/a\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? {'a': 1} : 'Y'/ | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', ''])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/a./\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? [1, [2]] : 'Y'/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', ''])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
%s/b/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? 1 + : 'Y'/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'a', 'b', 'a', 'éa'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
try | %s/a*\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? [{}][0] . line('.') : 'Y'/ | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'ab', '', ''])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
s/a./\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? [{}][0] . line('.') : 'Y' . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'ba', ''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run()
  %s/[ab]\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? nosuch : 'Y' . "\r"/ge
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? 1 + : 'Y' . "Z\rW"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
try | s/\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? [1, [2]] : 'Y'/e | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run()
  %s/a*\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? function('tr') : 'Y' . "\r"/gn
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
try | %s/\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? nosuch . toupper('x') : 'Y' . "Z\rW"/ | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
%s/$/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? {'a': 1} : 'Y' . "Z\rW"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
function! Run() abort
  s/a*\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? 1 + : 'Y' . "\r"/n
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'aa b', 'bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? nosuch : 'Y' . "\r"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? [{}][0] . line('.') : 'Y' . "Z\rW"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'a', 'aa b', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run() abort
  s/\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? 1 + : 'Y' . "Z\rW"/e
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'a'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run() abort
  s/a./\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? [{}][0] . line('.') : 'Y' . "Z\rW"/e
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'xax', 'a', 'ab'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
%s/$/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? {'a': 1} : 'Y' . "Z\rW"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? 1 + : 'Y'/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run() abort
  s/b\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? {'a': 1} : 'Y'/e
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'a', 'bab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
function! Run() abort
  s/a\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? [{}][0] . line('.') : 'Y'/
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'b', '', 'ab', ''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run() abort
  %s/x\na/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? nosuch . toupper('x') : 'Y' . "\r"/e
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run() abort
  %s/[ab]\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? {'a': 1} : 'Y' . "\r"/
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'aa b', 'b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! %s/b$/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? {'a': 1} : 'Y'/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'bab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
%s/\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? nosuch : 'Y' . "Z\rW"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/^/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? {'a': 1} : 'Y' . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
%s/$/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? [{}][0] . line('.') : 'Y'/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run() abort
  %s/[ab]\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? [{}][0] . line('.') : 'Y'/
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'ba', '', 'ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? function('tr') : 'Y' . "\r"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
try | %s/[ab]\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? nosuch . toupper('x') : 'Y'/ | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'b', 'aa b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
function! Run()
  s/a/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? [1, [2]] : 'Y' . "\r"/g
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
%s/[ab]\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? function('tr') : 'Y' . "Z\rW"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'aa b', 'aa b', 'ba', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
function! Run() abort
  s/a./\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? {'a': 1} : 'Y' . "\r"/
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run()
  %s/^/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? 1 + : 'Y'/
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'a', 'xax', 'ab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
s/\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? 1 + : 'Y' . "Z\rW"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run()
  s/a./\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? function('tr') : 'Y' . "Z\rW"/g
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'aa b', 'ab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
try | s/a\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? [{}][0] . line('.') : 'Y' . "Z\rW"/e | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? [1, [2]] : 'Y' . "\r"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'b', '', 'ab', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
s/$/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? 1 + : 'Y'/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', '', 'éa', 'a'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
function! Run() abort
  %s/a/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? nosuch : 'Y'/g
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'ab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
try | %s/^/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? [1, [2]] : 'Y'/ | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'ba', 'b', 'xax', 'aa b'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
silent! %s/[ab]\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? {'a': 1} : 'Y' . "Z\rW"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'ab', 'aa b', 'b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? [1, [2]] : 'Y' . "Z\rW"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'a', 'a', 'aa b'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
try | %s/\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? function('tr') : 'Y' . "Z\rW"/ | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'ba', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
try | s/b$/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? nosuch : 'Y'/gn | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'xax', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
%s/a\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? [{}][0] . line('.') : 'Y'/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'a', 'bab', 'a'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/[ab]\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? nosuch . toupper('x') : 'Y'/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'bab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
try | s/\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? 1 + : 'Y'/ | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'éa', 'éa', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/x\na/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? {'a': 1} : 'Y' . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run()
  s/a./\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? [{}][0] . line('.') : 'Y'/e
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? [1, [2]] : 'Y'/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'éa', 'ab', '', 'bab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! s/a\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? nosuch : 'Y' . "Z\rW"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'bab', 'a'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
%s/\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? nosuch : 'Y' . "\r"/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run() abort
  %s/a/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? [1, [2]] : 'Y' . "\r"/
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'bab', 'aa b', 'éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run()
  s/b/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? {'a': 1} : 'Y'/g
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', '', 'a', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
function! Run()
  %s/b/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? 1 + : 'Y' . "Z\rW"/g
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'bab', 'xax'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
function! Run()
  %s/x\na/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? 1 + : 'Y' . "\r"/
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'bab', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/[ab]\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? function('tr') : 'Y'/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'ba', 'a'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run()
  %s/[ab]\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? nosuch . toupper('x') : 'Y' . "\r"/ge
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', '', ''])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
try | s/^/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? [1, [2]] : 'Y'/ge | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
%s/a./\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? function('tr') : 'Y'/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run() abort
  %s/[ab]\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? nosuch : 'Y' . "Z\rW"/e
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'a', 'a', 'ba', 'ab'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
function! Run() abort
  %s/a/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? nosuch : 'Y' . "Z\rW"/gn
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', '', 'éa'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
function! Run() abort
  %s/x\na/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? [1, [2]] : 'Y'/
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'a', 'bab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
function! Run()
  s/a*\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? 1 + : 'Y'/
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', '', 'xax', 'éa', 'xax'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
function! Run()
  s/[ab]\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? nosuch : 'Y'/ge
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'b', 'xax', 'éa'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
silent! s/\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? function('tr') : 'Y' . "Z\rW"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', '', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
function! Run() abort
  %s/a\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? nosuch : 'Y' . "Z\rW"/e
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'xax', 'xax', 'ba', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run() abort
  %s/b\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? 1 + : 'Y'/e
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'a', 'ba', 'ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
%s/b\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? [1, [2]] : 'Y' . "Z\rW"/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'xax', 'éa', 'ba', ''])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
function! Run() abort
  %s/b/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? {'a': 1} : 'Y' . "Z\rW"/gn
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
s/a/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? {'a': 1} : 'Y' . "Z\rW"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'bab', 'xax', 'b', 'ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
try | %s/^/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? {'a': 1} : 'Y' . "Z\rW"/gn | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'ab', 'b', 'aa b', 'bab'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
function! Run() abort
  s/a/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? nosuch . toupper('x') : 'Y'/e
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'éa', 'ab', 'ba'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
%s/a/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? {'a': 1} : 'Y' . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'ab'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
silent! s/b/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? [1, [2]] : 'Y' . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'ba', '', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
function! Run()
  %s/a\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? 1 + : 'Y' . "Z\rW"/ge
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/$/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? {'a': 1} : 'Y'/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'bab', 'a', 'aa b', 'éa'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
try | s/[ab]\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? nosuch . toupper('x') : 'Y' . "\r"/e | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/$/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? function('tr') : 'Y'/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'a', '', 'bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
s/b$/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? [1, [2]] : 'Y' . "Z\rW"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'éa', 'aa b', 'bab', 'bab'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
%s/a\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? [{}][0] . line('.') : 'Y' . "\r"/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'aa b', ''])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
function! Run()
  s/b$/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? nosuch : 'Y' . "\r"/
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! %s/a*\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? 1 + : 'Y'/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'xax'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run()
  s/\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? [1, [2]] : 'Y'/g
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'a', 'aa b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
s/a*\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? nosuch : 'Y'/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'bab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/b/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? nosuch : 'Y'/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'ba', 'bab', 'a'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
try | s/$/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? nosuch : 'Y' . "Z\rW"/g | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run() abort
  s/[ab]\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? nosuch : 'Y'/n
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
function! Run()
  %s/\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? {'a': 1} : 'Y'/ge
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ab', 'b', '', 'éa', 'ab'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
function! Run()
  s/b/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? [{}][0] . line('.') : 'Y'/g
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'ab'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
try | s/$/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? [1, [2]] : 'Y'/g | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', '', 'bab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
%s/x\na/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? function('tr') : 'Y'/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? [{}][0] . line('.') : 'Y'/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'ab', ''])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
s/^/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? [1, [2]] : 'Y' . "Z\rW"/
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', '', 'a', 'bab'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
silent! s/x\na/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? nosuch : 'Y'/gn
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['b', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run() abort
  %s/b\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? [{}][0] . line('.') : 'Y'/n
  let g:log += ['after']
endfunction
silent! call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
try | %s/\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? nosuch . toupper('x') : 'Y'/e | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['', 'éa'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
silent! s/\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? [{}][0] . line('.') : 'Y'/e
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'ba', ''])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
function! Run()
  %s/b$/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? 1 + : 'Y' . "\r"/gn
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b', 'xax', 'aa b', 'ba', 'b'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
function! Run()
  %s/^/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? nosuch : 'Y'/e
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['éa', 'ab', 'xax', 'xax'])
let g:log = []
call cursor(4, 1)
let v:errmsg = ''
function! Run()
  s/^/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? nosuch . toupper('x') : 'Y'/e
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['ba', 'b', 'b'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
try | %s/a./\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? {'a': 1} : 'Y'/ | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'xax', 'a', 'ba', 'xax'])
let g:log = []
call cursor(2, 1)
let v:errmsg = ''
try | %s/a./\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? [{}][0] . line('.') : 'Y' . "\r"/ | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['xax', '', 'ab', 'ba', 'bab'])
let g:log = []
call cursor(5, 1)
let v:errmsg = ''
%s/a\n/\=len(add(g:log, line('.') . ':' . col('.'))) == 3 ? 1 + : 'Y'/g
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
function! Run()
  s/a*\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? 1 + : 'Y' . "\r"/e
  let g:log += ['after']
endfunction
call Run()
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['a', 'aa b'])
let g:log = []
call cursor(1, 1)
let v:errmsg = ''
try | %s/a*\nb/\=len(add(g:log, line('.') . ':' . col('.'))) == 1 ? nosuch . toupper('x') : 'Y'/e | catch | let g:log += ['caught ' . v:exception] | endtry
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
"---
set report=0
call setline(1, ['bab', 'a', 'ab', 'b', 'bab'])
let g:log = []
call cursor(3, 1)
let v:errmsg = ''
%s/^/\=len(add(g:log, line('.') . ':' . col('.'))) == 2 ? nosuch : 'Y' . "Z\rW"/ge
echo string(g:log)
echo string(getline(1, '$')) line('.') col('.') v:errmsg
