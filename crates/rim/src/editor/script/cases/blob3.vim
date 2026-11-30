echo delete('')
"---
call writefile(['a'], 'f')
echo delete('f', '') filereadable('f')
"---
call writefile(['a'], 'f', '')
echo filereadable('f')
"---
echo delete('x')
"---
call writefile(['a'], 'f')
echo delete('f', 'x') filereadable('f')
"---
call writefile(['a'], 'f', 'x')
echo filereadable('f')
"---
echo delete(1)
"---
call writefile(['a'], 'f')
echo delete('f', 1) filereadable('f')
"---
call writefile(['a'], 'f', 1)
echo filereadable('f')
"---
echo delete([])
"---
call writefile(['a'], 'f')
echo delete('f', []) filereadable('f')
"---
call writefile(['a'], 'f', [])
echo filereadable('f')
"---
echo delete({})
"---
call writefile(['a'], 'f')
echo delete('f', {}) filereadable('f')
"---
call writefile(['a'], 'f', {})
echo filereadable('f')
"---
echo delete(1.5)
"---
call writefile(['a'], 'f')
echo delete('f', 1.5) filereadable('f')
"---
call writefile(['a'], 'f', 1.5)
echo filereadable('f')
"---
echo delete(v:true)
"---
call writefile(['a'], 'f')
echo delete('f', v:true) filereadable('f')
"---
call writefile(['a'], 'f', v:true)
echo filereadable('f')
"---
echo delete(v:null)
"---
call writefile(['a'], 'f')
echo delete('f', v:null) filereadable('f')
"---
call writefile(['a'], 'f', v:null)
echo filereadable('f')
"---
echo delete(0z01)
"---
call writefile(['a'], 'f')
echo delete('f', 0z01) filereadable('f')
"---
call writefile(['a'], 'f', 0z01)
echo filereadable('f')
"---
call writefile(['a'], 'f')
echo delete('f') filereadable('f') delete('f')
"---
call writefile(['a'], 'f')
echo delete('f', 'rf') filereadable('f')
"---
call writefile(['a'], 'f')
echo delete('f', 'd') filereadable('f')
"---
call mkdir('d')
echo delete('d') isdirectory('d')
"---
call mkdir('d')
echo delete('d', 'd') isdirectory('d')
"---
call mkdir('d/e/f', 'p')
call writefile(['a'], 'd/e/g')
echo delete('d', 'd') delete('d', 'rf') isdirectory('d')
"---
call mkdir('d')
call writefile(['a'], 'd/g')
echo delete('d', 'd') isdirectory('d')
"---
echo delete('nosuch') delete('nosuch', 'd') delete('nosuch', 'rf')
"---
echo delete('f', 'xx')
"---
echo delete('f', 'RF')
"---
echo delete('f', 'rf ')
"---
echo delete()
"---
echo delete('a', 'b', 'c')
"---
call writefile(['a'], 'f')
call delete('f', 'x')
echo filereadable('f')
"---
call writefile(['a'], 'f')
call writefile(['b'], 'g')
call delete('f')
echo filereadable('f') filereadable('g')
"---
call mkdir('d')
call writefile(['a'], 'd/f')
call writefile(['b'], 'g')
echo delete('d', 'rf') isdirectory('d') filereadable('g')
"---
function! F()
 call writefile(['a'], 'f', 'D')
 echo filereadable('f')
endfunction
call F()
echo filereadable('f')
"---
call writefile(['a'], 'f', 'D')
echo filereadable('f')
"---
call writefile(['a'], 'f', 'bD')
echo filereadable('f')
"---
call writefile(['a'], '', 'D')
"---
call writefile(['a'], 'f', 'Dx')
echo filereadable('f')
"---
function! F()
 echo writefile(['a'], 'f', 'D')
endfunction
call F()
echo filereadable('f')
"---
function! F()
 echo writefile(['a'], 'f', 'D') writefile(['b'], 'f', 'aD')
 echo readblob('f')
endfunction
call F()
echo filereadable('f')
"---
function! F()
 call writefile(0z0102, 'f', 'D')
 echo readblob('f')
endfunction
call F()
echo filereadable('f')
"---
function! G()
 call writefile(['a'], 'g', 'D')
endfunction
function! F()
 call G()
 echo filereadable('g')
endfunction
call F()
echo filereadable('g')
"---
function! F()
 call writefile(['a'], 'f', 'D')
 call writefile(['b'], 'g', 'D')
 call add(g:r, 1)
endfunction
let g:r = []
call F()
echo filereadable('f') filereadable('g')
"---
function! F() abort
 call writefile(['a'], 'f', 'D')
 throw 'x'
endfunction
try | call F() | catch | echo v:exception filereadable('f') | endtry
"---
function! F()
 call writefile(['a'], 'f', 'D')
 return 5
endfunction
echo F() filereadable('f')
"---
function! F()
 call writefile(['a'], 'sub/f', 'pD')
endfunction
call F()
echo isdirectory('sub') filereadable('sub/f')
"---
function! F()
 call writefile(['a'], 'sub/f', 'D')
endfunction
call F()
"---
function! F()
 defer delete('f')
 call writefile(['a'], 'f')
 echo filereadable('f')
endfunction
call F()
echo filereadable('f')
"---
function! F()
 defer delete('d', 'rf')
 call mkdir('d/x', 'p')
 call writefile(['a'], 'd/x/f')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 defer delete()
endfunction
call F()
"---
function! F()
 defer delete('a', 'b', 'c')
endfunction
call F()
"---
function! F()
 defer delete('f', 'zz')
endfunction
call F()
echo 'after'
"---
echo exists('*delete') exists('*reduce') exists('*readblob') exists('*blob2list') exists('*list2blob') has('blob')
"---
echo mkdir('d', '') isdirectory('d')
"---
echo mkdir('d/e/f', '') isdirectory('d/e/f') isdirectory('d')
"---
call mkdir('d')
echo mkdir('d', '') isdirectory('d')
"---
call mkdir('d')
call writefile(['a'], 'd/x')
function! F()
 echo mkdir('d', '')
endfunction
call F()
echo isdirectory('d') filereadable('d/x')
"---
function! F()
 echo mkdir('d', '') mkdir('d/e/f', '')
 echo isdirectory('d') isdirectory('d/e/f')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e/f')
"---
function! F()
 echo mkdir('d/e', '')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d///', '')
 echo isdirectory('d')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d/e/f/', '')
 call writefile(['a'], 'd/e/f/x')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e')
"---
call writefile(['a'], 'file')
echo mkdir('file', '') mkdir('file/d', '')
"---
echo mkdir('d', 'p') isdirectory('d')
"---
echo mkdir('d/e/f', 'p') isdirectory('d/e/f') isdirectory('d')
"---
call mkdir('d')
echo mkdir('d', 'p') isdirectory('d')
"---
call mkdir('d')
call writefile(['a'], 'd/x')
function! F()
 echo mkdir('d', 'p')
endfunction
call F()
echo isdirectory('d') filereadable('d/x')
"---
function! F()
 echo mkdir('d', 'p') mkdir('d/e/f', 'p')
 echo isdirectory('d') isdirectory('d/e/f')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e/f')
"---
function! F()
 echo mkdir('d/e', 'p')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d///', 'p')
 echo isdirectory('d')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d/e/f/', 'p')
 call writefile(['a'], 'd/e/f/x')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e')
"---
call writefile(['a'], 'file')
echo mkdir('file', 'p') mkdir('file/d', 'p')
"---
echo mkdir('d', 'D') isdirectory('d')
"---
echo mkdir('d/e/f', 'D') isdirectory('d/e/f') isdirectory('d')
"---
call mkdir('d')
echo mkdir('d', 'D') isdirectory('d')
"---
call mkdir('d')
call writefile(['a'], 'd/x')
function! F()
 echo mkdir('d', 'D')
endfunction
call F()
echo isdirectory('d') filereadable('d/x')
"---
function! F()
 echo mkdir('d', 'D') mkdir('d/e/f', 'D')
 echo isdirectory('d') isdirectory('d/e/f')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e/f')
"---
function! F()
 echo mkdir('d/e', 'D')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d///', 'D')
 echo isdirectory('d')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d/e/f/', 'D')
 call writefile(['a'], 'd/e/f/x')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e')
"---
call writefile(['a'], 'file')
echo mkdir('file', 'D') mkdir('file/d', 'D')
"---
echo mkdir('d', 'R') isdirectory('d')
"---
echo mkdir('d/e/f', 'R') isdirectory('d/e/f') isdirectory('d')
"---
call mkdir('d')
echo mkdir('d', 'R') isdirectory('d')
"---
call mkdir('d')
call writefile(['a'], 'd/x')
function! F()
 echo mkdir('d', 'R')
endfunction
call F()
echo isdirectory('d') filereadable('d/x')
"---
function! F()
 echo mkdir('d', 'R') mkdir('d/e/f', 'R')
 echo isdirectory('d') isdirectory('d/e/f')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e/f')
"---
function! F()
 echo mkdir('d/e', 'R')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d///', 'R')
 echo isdirectory('d')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d/e/f/', 'R')
 call writefile(['a'], 'd/e/f/x')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e')
"---
call writefile(['a'], 'file')
echo mkdir('file', 'R') mkdir('file/d', 'R')
"---
echo mkdir('d', 'pD') isdirectory('d')
"---
echo mkdir('d/e/f', 'pD') isdirectory('d/e/f') isdirectory('d')
"---
call mkdir('d')
echo mkdir('d', 'pD') isdirectory('d')
"---
call mkdir('d')
call writefile(['a'], 'd/x')
function! F()
 echo mkdir('d', 'pD')
endfunction
call F()
echo isdirectory('d') filereadable('d/x')
"---
function! F()
 echo mkdir('d', 'pD') mkdir('d/e/f', 'pD')
 echo isdirectory('d') isdirectory('d/e/f')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e/f')
"---
function! F()
 echo mkdir('d/e', 'pD')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d///', 'pD')
 echo isdirectory('d')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d/e/f/', 'pD')
 call writefile(['a'], 'd/e/f/x')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e')
"---
call writefile(['a'], 'file')
echo mkdir('file', 'pD') mkdir('file/d', 'pD')
"---
echo mkdir('d', 'pR') isdirectory('d')
"---
echo mkdir('d/e/f', 'pR') isdirectory('d/e/f') isdirectory('d')
"---
call mkdir('d')
echo mkdir('d', 'pR') isdirectory('d')
"---
call mkdir('d')
call writefile(['a'], 'd/x')
function! F()
 echo mkdir('d', 'pR')
endfunction
call F()
echo isdirectory('d') filereadable('d/x')
"---
function! F()
 echo mkdir('d', 'pR') mkdir('d/e/f', 'pR')
 echo isdirectory('d') isdirectory('d/e/f')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e/f')
"---
function! F()
 echo mkdir('d/e', 'pR')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d///', 'pR')
 echo isdirectory('d')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d/e/f/', 'pR')
 call writefile(['a'], 'd/e/f/x')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e')
"---
call writefile(['a'], 'file')
echo mkdir('file', 'pR') mkdir('file/d', 'pR')
"---
echo mkdir('d', 'DR') isdirectory('d')
"---
echo mkdir('d/e/f', 'DR') isdirectory('d/e/f') isdirectory('d')
"---
call mkdir('d')
echo mkdir('d', 'DR') isdirectory('d')
"---
call mkdir('d')
call writefile(['a'], 'd/x')
function! F()
 echo mkdir('d', 'DR')
endfunction
call F()
echo isdirectory('d') filereadable('d/x')
"---
function! F()
 echo mkdir('d', 'DR') mkdir('d/e/f', 'DR')
 echo isdirectory('d') isdirectory('d/e/f')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e/f')
"---
function! F()
 echo mkdir('d/e', 'DR')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d///', 'DR')
 echo isdirectory('d')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d/e/f/', 'DR')
 call writefile(['a'], 'd/e/f/x')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e')
"---
call writefile(['a'], 'file')
echo mkdir('file', 'DR') mkdir('file/d', 'DR')
"---
echo mkdir('d', 'pDR') isdirectory('d')
"---
echo mkdir('d/e/f', 'pDR') isdirectory('d/e/f') isdirectory('d')
"---
call mkdir('d')
echo mkdir('d', 'pDR') isdirectory('d')
"---
call mkdir('d')
call writefile(['a'], 'd/x')
function! F()
 echo mkdir('d', 'pDR')
endfunction
call F()
echo isdirectory('d') filereadable('d/x')
"---
function! F()
 echo mkdir('d', 'pDR') mkdir('d/e/f', 'pDR')
 echo isdirectory('d') isdirectory('d/e/f')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e/f')
"---
function! F()
 echo mkdir('d/e', 'pDR')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d///', 'pDR')
 echo isdirectory('d')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d/e/f/', 'pDR')
 call writefile(['a'], 'd/e/f/x')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e')
"---
call writefile(['a'], 'file')
echo mkdir('file', 'pDR') mkdir('file/d', 'pDR')
"---
echo mkdir('d', 'x') isdirectory('d')
"---
echo mkdir('d/e/f', 'x') isdirectory('d/e/f') isdirectory('d')
"---
call mkdir('d')
echo mkdir('d', 'x') isdirectory('d')
"---
call mkdir('d')
call writefile(['a'], 'd/x')
function! F()
 echo mkdir('d', 'x')
endfunction
call F()
echo isdirectory('d') filereadable('d/x')
"---
function! F()
 echo mkdir('d', 'x') mkdir('d/e/f', 'x')
 echo isdirectory('d') isdirectory('d/e/f')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e/f')
"---
function! F()
 echo mkdir('d/e', 'x')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d///', 'x')
 echo isdirectory('d')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d/e/f/', 'x')
 call writefile(['a'], 'd/e/f/x')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e')
"---
call writefile(['a'], 'file')
echo mkdir('file', 'x') mkdir('file/d', 'x')
"---
echo mkdir('d', 'd') isdirectory('d')
"---
echo mkdir('d/e/f', 'd') isdirectory('d/e/f') isdirectory('d')
"---
call mkdir('d')
echo mkdir('d', 'd') isdirectory('d')
"---
call mkdir('d')
call writefile(['a'], 'd/x')
function! F()
 echo mkdir('d', 'd')
endfunction
call F()
echo isdirectory('d') filereadable('d/x')
"---
function! F()
 echo mkdir('d', 'd') mkdir('d/e/f', 'd')
 echo isdirectory('d') isdirectory('d/e/f')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e/f')
"---
function! F()
 echo mkdir('d/e', 'd')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d///', 'd')
 echo isdirectory('d')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d/e/f/', 'd')
 call writefile(['a'], 'd/e/f/x')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e')
"---
call writefile(['a'], 'file')
echo mkdir('file', 'd') mkdir('file/d', 'd')
"---
echo mkdir('d', 1) isdirectory('d')
"---
echo mkdir('d/e/f', 1) isdirectory('d/e/f') isdirectory('d')
"---
call mkdir('d')
echo mkdir('d', 1) isdirectory('d')
"---
call mkdir('d')
call writefile(['a'], 'd/x')
function! F()
 echo mkdir('d', 1)
endfunction
call F()
echo isdirectory('d') filereadable('d/x')
"---
function! F()
 echo mkdir('d', 1) mkdir('d/e/f', 1)
 echo isdirectory('d') isdirectory('d/e/f')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e/f')
"---
function! F()
 echo mkdir('d/e', 1)
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d///', 1)
 echo isdirectory('d')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 echo mkdir('d/e/f/', 1)
 call writefile(['a'], 'd/e/f/x')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e')
"---
call writefile(['a'], 'file')
echo mkdir('file', 1) mkdir('file/d', 1)
"---
echo mkdir('d', 'p', 0) isdirectory('d')
"---
echo mkdir('d', '', 0) isdirectory('d')
"---
echo mkdir('d', 'D', 0)
"---
echo mkdir('d', 'p', 493) isdirectory('d')
"---
echo mkdir('d', '', 493) isdirectory('d')
"---
echo mkdir('d', 'D', 493)
"---
echo mkdir('d', 'p', 448) isdirectory('d')
"---
echo mkdir('d', '', 448) isdirectory('d')
"---
echo mkdir('d', 'D', 448)
"---
echo mkdir('d', 'p', -1) isdirectory('d')
"---
echo mkdir('d', '', -1) isdirectory('d')
"---
echo mkdir('d', 'D', -1)
"---
echo mkdir('d', 'p', 1.5) isdirectory('d')
"---
echo mkdir('d', '', 1.5) isdirectory('d')
"---
echo mkdir('d', 'D', 1.5)
"---
echo mkdir('d', 'p', 'a') isdirectory('d')
"---
echo mkdir('d', '', 'a') isdirectory('d')
"---
echo mkdir('d', 'D', 'a')
"---
echo mkdir('d', 'p', []) isdirectory('d')
"---
echo mkdir('d', '', []) isdirectory('d')
"---
echo mkdir('d', 'D', [])
"---
echo mkdir('d', 'p', 0z01) isdirectory('d')
"---
echo mkdir('d', '', 0z01) isdirectory('d')
"---
echo mkdir('d', 'D', 0z01)
"---
echo mkdir('d', 'p', v:true) isdirectory('d')
"---
echo mkdir('d', '', v:true) isdirectory('d')
"---
echo mkdir('d', 'D', v:true)
"---
echo mkdir('d', 'p', 99999999999) isdirectory('d')
"---
echo mkdir('d', '', 99999999999) isdirectory('d')
"---
echo mkdir('d', 'D', 99999999999)
"---
echo mkdir('')
"---
echo mkdir('', 'p')
"---
echo mkdir('/')
"---
echo mkdir('/', 'p')
"---
echo mkdir()
"---
echo mkdir('a', 'b', 'c', 'd')
"---
echo mkdir([])
"---
echo mkdir({}, 'p')
"---
echo mkdir('.', 'p') mkdir('..', 'p') mkdir('.')
"---
echo mkdir('a/../b', 'p') isdirectory('a') isdirectory('b')
"---
function! F()
 call mkdir('d', 'D')
 call writefile(['a'], 'd/x')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 call mkdir('d', 'R')
 call writefile(['a'], 'd/x')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 call mkdir('d/e', 'pR')
 call writefile(['a'], 'd/e/x')
endfunction
call F()
echo isdirectory('d')
"---
function! F()
 call mkdir('d/e', 'pD')
endfunction
call F()
echo isdirectory('d') isdirectory('d/e')
