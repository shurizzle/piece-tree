call mkdir('sub/deeper', 'p')
let g:top = getcwd()
function N(d)
  return a:d ==# g:top || fnamemodify(a:d, ':t') ==# fnamemodify(g:top, ':t') ? 'TOP' : fnamemodify(a:d, ':t')
endfunction
autocmd DirChangedPre * echo 'Pre' expand('<amatch>') N(expand('<afile>')) v:event.scope N(v:event.directory) v:event.changed_window N(getcwd())
autocmd DirChanged * echo 'Changed' expand('<amatch>') N(expand('<afile>')) v:event.scope N(v:event.cwd) v:event.changed_window N(getcwd())
cd sub
cd deeper
cd ..
cd .
execute 'cd' fnameescape(getcwd())
cd -
try | cd nosuchdir | catch | echo v:exception | endtry
execute 'cd' fnameescape(g:top)
autocmd! DirChangedPre
autocmd! DirChanged
autocmd DirChanged global echo 'global only'
autocmd DirChanged window echo 'window only'
cd sub
execute 'cd' fnameescape(g:top)
autocmd! DirChanged
autocmd DirChanged * cd sub | echo 'nested' N(getcwd())
cd sub/deeper
echo N(getcwd())
execute 'cd' fnameescape(g:top)
