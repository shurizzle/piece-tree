call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal ru&
call MK()
normal! 3G
set busy?
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf&
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ru&
setlocal busy=2
call E({'fillchar': '-'})
set ru
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%f
setglobal stl=%m%r
call E()
set ruf=%-5(%l%)
vsplit
setlocal busy=2
echo nvim_eval_statusline('%S', {})
set invruler
set busy=1
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%{1
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set stl=%{%'%l'%}
echo nvim_eval_statusline('%S', {})
buffer 1
set ruf=%-5(%l%)
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal ru&
call V()
set nomodified
call E()
normal! 5G
call E({'fillchar': '-'})
set noruler
set ru&
set sloc&
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%(
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
setglobal stl=
call E({'maxwidth': 20})
set sloc=x
set stl=
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf?
setlocal stl=%l
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noru
set ruf=%-5(%l%)
call E({'maxwidth': 20})
set ruf?
call V()
set sloc=x
call E({'winid': win_getid()})
set stl=%!1
set nomodifiable
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=tabline
echo nvim_eval_statusline('%P|%l,%c%V', {})
set sloc=tabline
set ruf?
set stl=%{1
close
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=1
setlocal stl<
call MK()
set stl=%f
setglobal ru&
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy?
set busy=-1
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=x
call E()
set ruler?
call MK()
set invru
set ruf=%-5(%l%)
call MK()
set stl=%1*a%2*b
call MK()
enew
call E({'winid': win_getid()})
set ruf=%-5(%l%)
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc&
set stl=%)
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%{
echo nvim_eval_statusline('%S', {})
set stl&vim
set stl=%{1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

only
call E({'fillchar': '-'})
setglobal stl=
call V()
set modified
call E({'winid': win_getid()})
set ru
setlocal stl=%l
call V()
set ruf=%{
only
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=
set ruf=%!x
echo nvim_eval_statusline('%S', {})
set ruf=%30(%l%)
call E({'winid': win_getid()})
set busy=-1
echo nvim_eval_statusline('%S', {})
set ruf=%30(%l%)
echo nvim_eval_statusline('%S', {})
setlocal stl=%l
set stl=%!1
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set invruler
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
only
normal! G
call E({'winid': win_getid()})
set ru&
call V()
set nomodifiable
call E({'winid': win_getid()})
set stl=%(
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set nomodified
set stl&
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl=
call E({'maxwidth': 20})
set stl=%#Error#x%*
call V()
set ru?
echo nvim_eval_statusline('%P|%l,%c%V', {})
set sloc=x
call E({'maxwidth': 20})
set ruf=
echo nvim_eval_statusline('%P|%l,%c%V', {})
setlocal busy=2
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru
echo nvim_eval_statusline('%P|%l,%c%V', {})
set modified
set stl=%#Error#x%*
call E({'winid': win_getid()})
normal! 3G
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=x
set nomodifiable
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc?
echo nvim_eval_statusline('%S', {})
setlocal stl=
call E()
normal! 5G
call E({'fillchar': '-'})
setlocal stl=%l
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 5G
set stl&
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=%m%r
echo nvim_eval_statusline('%S', {})
setglobal ru&
call E({'winid': win_getid()})
set stl=%-5.3f|
set busy=1
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 12G3|
call E({'maxwidth': 20})
set sloc&
call MK()
set busy=-1
split
call E()
set sloc?
setlocal stl=
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
enew
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=x
call V()
set stl=%{%'%l'%}
call E({'maxwidth': 20})
close
echo nvim_eval_statusline('%S', {})
set stl=%)
set ruf=%{
echo nvim_eval_statusline('%P|%l,%c%V', {})
split
set stl=%(
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%{1
set sloc&
call E()
setlocal busy=2
echo nvim_eval_statusline('%S', {})
setlocal stl=%l
call E({'maxwidth': 20})
set ru?
set stl=%1*a%2*b
set ruf=
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 5G
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
only
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%-5(%l%)
setlocal stl=%l
set sloc&
call V()
set stl=%{1
call E({'maxwidth': 20})
set ruf&
call MK()
set nomodifiable
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&vim
echo nvim_eval_statusline('%S', {})
set invru
echo nvim_eval_statusline('%S', {})
set ruf=%!x
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noru
set sloc=x
set stl=%#Error#x%*
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruler?
echo nvim_eval_statusline('%S', {})
set nomodified
set stl=%#Error#x%*
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 12G3|
set stl=%)
call V()
set stl=%!1
call MK()
set ru
set ru&
set ruf=%30(%l%)
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 5G
call E({'winid': win_getid()})
set modified
call E()
set ruf=%l/%L
echo nvim_eval_statusline('%S', {})
set stl=%-5.3f|
call MK()
set noru
call E({'fillchar': '-'})
set sloc=x
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf?
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=
call E({'maxwidth': 20})
normal! 5G
split
setlocal stl=%l
call V()
set nomodified
call E({'maxwidth': 20})
set stl=%{%'%l'%}
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

buffer 1
call E({'fillchar': '-'})
set sloc?
normal! 5G
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%{
call E({'maxwidth': 20})
normal! 12G3|
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set invru
set ruf=%30(%l%)
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=
echo nvim_eval_statusline('%S', {})
set sloc=tabline
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%)
call E({'maxwidth': 20})
set modified
echo nvim_eval_statusline('%S', {})
set stl=%(
echo nvim_eval_statusline('%P|%l,%c%V', {})
normal! 3G
echo nvim_eval_statusline('%P|%l,%c%V', {})
set noruler
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru?
set stl&vim
vsplit
call MK()
set ruler?
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=x
call E()
set invruler
call E({'fillchar': '-'})
set stl&vim
set busy?
call MK()
set modified
set busy=-1
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%!1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%-5(%l%)
set busy=-1
call E({'fillchar': '-'})
set invruler
call E({'fillchar': '-'})
enew
echo nvim_eval_statusline('%S', {})
set ruf=%!x
call E({'winid': win_getid()})
set sloc=tabline
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruf=%!x
set sloc=last
call E({'maxwidth': 20})
set ruf=%!x
call E({'maxwidth': 20})
set stl=%!1
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

buffer 1
set stl=%(
call V()
set sloc&
echo nvim_eval_statusline('%S', {})
vsplit
set stl=%)
call E({'fillchar': '-'})
set nomodifiable
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%1*a%2*b
call E({'winid': win_getid()})
set sloc=statusline
set stl=
set busy=0
vsplit
echo nvim_eval_statusline('%P|%l,%c%V', {})
set nomodified
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal busy=2
call V()
normal! 12G3|
set stl=%{1
set ru?
call E({'fillchar': '-'})
setlocal stl<
set stl=%-5.3f|
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%{%'%l'%}
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc&
call E({'fillchar': '-'})
set stl=%)
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=statusline
set stl&
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%{
call MK()
set noruler
setglobal stl=
set ruf?
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=
set ruf=
set stl=%{%'%l'%}
set nomodifiable
call V()
set busy=x
call E()
set sloc=x
call V()
set invruler
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=%m%r
echo nvim_eval_statusline('%S', {})
set stl=%{%'%l'%}
set ruf=%-5(%l%)
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
enew
set busy=0
call E()
normal! 12G3|
call MK()
set busy=0
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

close
call MK()
set stl=%!1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%{%'%l'%}
echo nvim_eval_statusline('%S', {})
set stl&
call E()
set stl=%)
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%1*a%2*b
call E()
set sloc=last
echo nvim_eval_statusline('%S', {})
setlocal stl=%l
setlocal stl=
call E()
set sloc=last
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=tabline
call E({'fillchar': '-'})
set ruf=
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf?
call E({'winid': win_getid()})
set ruf=%l/%L
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=x
call E({'winid': win_getid()})
set stl=
set busy?
set ruf=%{
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc?
call E()
set ruler?
call E({'fillchar': '-'})
set stl&
call E()
set stl=%-5.3f|
set nomodified
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ruf=
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl=%l
echo nvim_eval_statusline('%S', {})
setglobal stl=
set stl=%1*a%2*b
set stl=%(
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruf=
echo nvim_eval_statusline('%S', {})
set stl=%1*a%2*b
set nomodifiable
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=statusline
set busy=0
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ruf=%!x
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl=%l
call E()
vsplit
call E({'maxwidth': 20})
set ruf=%{
call E()
set modified
setlocal stl=
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=%m%r
call E({'maxwidth': 20})
set ruf=
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

vsplit
set noru
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%!1
call E()
set stl=%(
call V()
set ru
set stl&
call MK()
split
split
call E({'fillchar': '-'})
set sloc?
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%-5.3f|
set invru
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

vsplit
set sloc?
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
enew
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf?
buffer 1
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
vsplit
call E({'maxwidth': 20})
set ru&
call E({'winid': win_getid()})
normal! 12G3|
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%-5.3f|
call E({'maxwidth': 20})
set ruf&
set sloc=statusline
call E({'maxwidth': 20})
set ruf?
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
setglobal stl=
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%{%'%l'%}
set nomodifiable
normal! G
set invruler
echo nvim_eval_statusline('%S', {})
set sloc=statusline
set nomodified
set sloc=x
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 3G
call E()
set stl=%1*a%2*b
set stl=
set ruf=%30(%l%)
call E()
set busy?
call V()
normal! G
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%!x
call V()
normal! G
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=0
echo nvim_eval_statusline('%S', {})
set busy=0
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%30(%l%)
close
set sloc=statusline
set busy=1
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
setlocal busy=2
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ru
call E({'winid': win_getid()})
set ruf=%30(%l%)
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! G
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%f
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%!1
call E({'fillchar': '-'})
setlocal stl=
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf&
call E({'fillchar': '-'})
set noru
echo nvim_eval_statusline('%S', {})
set nomodified
call E()
set ruf?
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set invru
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set sloc=x
set ruf=
echo nvim_eval_statusline('%S', {})
setlocal stl=%l
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noru
normal! G
split
call MK()
set ruf&
call E()
set stl=%#Error#x%*
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set stl&vim
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru?
set nomodifiable
set ruf?
call MK()
setlocal stl<
set ruf=%30(%l%)
call E({'fillchar': '-'})
only
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=-1
call E({'winid': win_getid()})
set busy=0
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%!1
call E({'fillchar': '-'})
setlocal stl<
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
normal! 5G
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%{
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%(
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=1
set sloc=statusline
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%-5(%l%)
set stl=%1*a%2*b
only
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl=%l
set ruf=%{
set ruf&
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=x
setglobal stl=
call V()
normal! G
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%(
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

only
set stl=%f
set noruler
call E({'winid': win_getid()})
setlocal busy=2
call E({'winid': win_getid()})
set ru&
call E({'fillchar': '-'})
set noru
call E({'fillchar': '-'})
set stl=%!1
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=last
set stl=%!1
call E({'fillchar': '-'})
enew
set ruf=%-5(%l%)
call E({'fillchar': '-'})
set nomodifiable
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%!1
echo nvim_eval_statusline('%S', {})
buffer 1
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%l/%L
call E({'maxwidth': 20})
set stl=%!1
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=%m%r
set stl=%f
set stl=%!1
set noru
echo nvim_eval_statusline('%P|%l,%c%V', {})
set nomodified
call MK()
setlocal busy=2
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=x
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruf=%-5(%l%)
echo nvim_eval_statusline('%P|%l,%c%V', {})
set busy=-1
set stl=%-5.3f|
set ruf=%30(%l%)
normal! 5G
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%{
call V()
set stl=%)
call E()
set sloc=x
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc&
call E({'maxwidth': 20})
split
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=-1
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ruf=%{
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&
call MK()
setglobal ru&
call MK()
set nomodifiable
set ruf=
call E({'winid': win_getid()})
set ruf=%l/%L
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=
set noru
call E({'winid': win_getid()})
set busy=0
call MK()
set ru&
set stl=%1*a%2*b
setlocal stl<
call E()
setglobal stl=%m%r
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noru
set sloc=tabline
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%{%'%l'%}
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set modified
echo nvim_eval_statusline('%S', {})
set invruler
call E()
set ruf=%-5(%l%)
call MK()
set sloc=last
call E({'maxwidth': 20})
setglobal ru&
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=statusline
call E()
set stl=%)
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=1
call E()
set stl=
call MK()
set ru&
call MK()
only
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=
set stl=%(
echo nvim_eval_statusline('%S', {})
set ru
call E({'winid': win_getid()})
set ruf=%30(%l%)
call E({'maxwidth': 20})
vsplit
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

split
call E()
set busy=x
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%l/%L
call V()
set stl&
setglobal ru&
set ru?
call E({'winid': win_getid()})
set stl=%{1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=0
normal! G
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%{
echo nvim_eval_statusline('%S', {})
set busy?
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=x
set ru
set stl=%-5.3f|
setglobal stl=
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=
set stl&
call E({'maxwidth': 20})
set stl=%1*a%2*b
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%!x
set ru?
set ru
call E({'winid': win_getid()})
set ruf=
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru&
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruf=%!x
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%{%'%l'%}
echo nvim_eval_statusline('%S', {})
normal! 5G
call V()
set busy=x
set stl=%{%'%l'%}
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 3G
call V()
set ruf=%{
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noru
call E()
set noru
echo nvim_eval_statusline('%S', {})
set ru
call E({'winid': win_getid()})
set ruf=%!x
call MK()
normal! 12G3|
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%1*a%2*b
call V()
setlocal busy=2
set stl=%{%'%l'%}
set sloc=statusline
set stl=%1*a%2*b
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru&
call E({'fillchar': '-'})
set busy?
call MK()
setlocal stl=
echo nvim_eval_statusline('%P|%l,%c%V', {})
set nomodifiable
call E()
setglobal ru&
echo nvim_eval_statusline('%P|%l,%c%V', {})
set nomodified
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

vsplit
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ruf=%!x
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
enew
echo nvim_eval_statusline('%S', {})
set ruf=
set stl=%!1
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%!1
setlocal busy=2
set stl=%!1
set busy=0
call E()
setglobal ru&
call V()
set sloc?
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set nomodified
set ruf=%30(%l%)
echo nvim_eval_statusline('%S', {})
only
set stl&vim
call E()
set busy=1
normal! G
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=statusline
call V()
set ruf=%30(%l%)
set sloc&
set invruler
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%#Error#x%*
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=last
echo nvim_eval_statusline('%S', {})
set ruf&
call E({'maxwidth': 20})
normal! 12G3|
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set noruler
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ru?
call E({'maxwidth': 20})
set ruf&
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%l/%L
call E({'winid': win_getid()})
set ruler?
call E({'winid': win_getid()})
set stl=%(
call E({'maxwidth': 20})
setlocal busy=2
call E({'fillchar': '-'})
set invru
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

buffer 1
call V()
set ru?
call E({'winid': win_getid()})
split
call MK()
set nomodified
call E({'fillchar': '-'})
enew
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ruf=
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%#Error#x%*
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ruf=%l/%L
set stl=%)
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc&
set busy=1
set busy=1
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruf=%l/%L
echo nvim_eval_statusline('%S', {})
set stl=%!1
call E({'fillchar': '-'})
set busy=1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&
set stl=%{%'%l'%}
normal! 12G3|
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy?
call MK()
set stl=%-5.3f|
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=1
set stl=%!1
call MK()
set ru?
normal! 12G3|
call E({'fillchar': '-'})
setglobal stl=
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%f
set busy?
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=-1
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set invru
call E()
setglobal stl=%m%r
echo nvim_eval_statusline('%S', {})
set stl=%#Error#x%*
call MK()
setlocal stl<
only
set stl=%{1
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

close
call MK()
set busy?
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%!x
call E({'fillchar': '-'})
set sloc=x
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%(
call V()
set ruf=%30(%l%)
echo nvim_eval_statusline('%S', {})
set stl=
call V()
set stl=%-5.3f|
echo nvim_eval_statusline('%P|%l,%c%V', {})
set invru
set ruf?
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%-5(%l%)
set stl=%1*a%2*b
set stl&
call E({'winid': win_getid()})
setglobal ru&
set stl=%!1
call E({'fillchar': '-'})
set ruf=%-5(%l%)
set stl=%#Error#x%*
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=%m%r
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
close
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=
call E()
setlocal stl=
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl=
call E({'winid': win_getid()})
set ruf=%-5(%l%)
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

buffer 1
call E({'fillchar': '-'})
set ruf=%-5(%l%)
setglobal stl=
call E()
set stl=%(
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=
echo nvim_eval_statusline('%S', {})
setlocal stl<
normal! 12G3|
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%-5(%l%)
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%f
call MK()
set ruler?
call E({'maxwidth': 20})
set sloc=x
set ruf=
echo nvim_eval_statusline('%S', {})
set busy=1
call E()
set ruf=%{
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set invru
call E({'maxwidth': 20})
set stl&vim
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set sloc=x
call V()
normal! 12G3|
call E()
set ru?
call E()
set sloc?
echo nvim_eval_statusline('%S', {})
set stl=%1*a%2*b
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=1
set sloc&
echo nvim_eval_statusline('%S', {})
set busy=1
set sloc=statusline
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set nomodified
set ruf=%l/%L
call E({'fillchar': '-'})
set ru
buffer 1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 5G
echo nvim_eval_statusline('%S', {})
setlocal busy=2
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl&
call V()
setlocal busy=2
echo nvim_eval_statusline('%P|%l,%c%V', {})
set invruler
call E()
set stl=%-5.3f|
call E({'maxwidth': 20})
vsplit
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%{1
call E({'winid': win_getid()})
set ruf&
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%!1
echo nvim_eval_statusline('%S', {})
set busy=x
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set stl&
set invru
call MK()
set ruf=%{
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%-5.3f|
echo nvim_eval_statusline('%S', {})
set noru
set nomodifiable
set ru
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf&
call V()
only
echo nvim_eval_statusline('%P|%l,%c%V', {})
normal! 12G3|
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl&vim
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

vsplit
call E({'winid': win_getid()})
set ruf=%!x
call E({'fillchar': '-'})
set ruf=%!x
set nomodified
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=1
echo nvim_eval_statusline('%P|%l,%c%V', {})
set nomodified
call E({'winid': win_getid()})
only
set stl=%-5.3f|
call V()
set ruf=%-5(%l%)
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set nomodified
set invruler
call V()
set invru
set ruf?
call E()
set stl=%1*a%2*b
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%#Error#x%*
call E()
set stl=%(
set ruf?
echo nvim_eval_statusline('%S', {})
set nomodified
call E({'winid': win_getid()})
set stl=
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
buffer 1
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=statusline
setlocal busy=2
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%-5.3f|
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=statusline
normal! 12G3|
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruf=
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ru&
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
setglobal stl=%m%r
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru&
call E({'fillchar': '-'})
set stl=%1*a%2*b
set invru
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 5G
call E()
set sloc?
echo nvim_eval_statusline('%S', {})
set stl=%#Error#x%*
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! G
call E()
set busy=-1
set modified
normal! G
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

only
call E({'maxwidth': 20})
set ru?
call V()
setlocal stl=
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&
normal! 12G3|
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noruler
set nomodifiable
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl&vim
set stl=%{%'%l'%}
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noruler
set busy=0
echo nvim_eval_statusline('%S', {})
set ru?
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru
set ru&
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noru
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruf=%{
call MK()
buffer 1
set stl=%#Error#x%*
call E({'maxwidth': 20})
set stl=%1*a%2*b
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=-1
echo nvim_eval_statusline('%P|%l,%c%V', {})
set busy=1
normal! 3G
call MK()
set stl=%f
set sloc=statusline
call E()
set stl&vim
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set modified
echo nvim_eval_statusline('%P|%l,%c%V', {})
normal! G
call V()
normal! 5G
set ruf=%-5(%l%)
call E({'maxwidth': 20})
vsplit
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set sloc=last
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set invruler
echo nvim_eval_statusline('%P|%l,%c%V', {})
normal! 3G
call E()
set stl=%1*a%2*b
set busy?
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc&
call MK()
set ru?
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ru?
call MK()
set busy=0
call E()
normal! 3G
set ruf=%{
set stl=%1*a%2*b
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 5G
setlocal busy=2
call E({'maxwidth': 20})
set stl=%-5.3f|
call MK()
set modified
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl=%l
call MK()
set stl=%{1
call MK()
setglobal ru&
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&
setlocal stl=
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ru
set ruf=%{
call E({'winid': win_getid()})
set ruf&
call MK()
setglobal ru&
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set busy=1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=-1
only
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%-5(%l%)
call E()
set stl=%1*a%2*b
close
call E()
set sloc=last
set busy=1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl=%l
set sloc=statusline
call MK()
set modified
call E()
set ru
set ruf=%!x
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

vsplit
call MK()
set ruf=%30(%l%)
set ru
call E()
set noru
set busy=x
call E({'fillchar': '-'})
set sloc&
enew
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

enew
only
echo nvim_eval_statusline('%S', {})
enew
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&vim
call MK()
vsplit
set invru
echo nvim_eval_statusline('%S', {})
set stl&vim
echo nvim_eval_statusline('%S', {})
set stl=%!1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%{
enew
normal! 12G3|
echo nvim_eval_statusline('%S', {})
set stl&vim
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru
call E({'winid': win_getid()})
set busy=0
call E({'maxwidth': 20})
normal! G
call E()
set ru?
set sloc=x
setlocal stl=%l
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc?
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%)
call E({'fillchar': '-'})
close
buffer 1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl<
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
setglobal stl=
call MK()
set stl=%f
set ruler?
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set modified
echo nvim_eval_statusline('%S', {})
set ruf=%{
call E({'winid': win_getid()})
set ruf=%!x
setglobal ru&
call E({'maxwidth': 20})
set busy=-1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set invru
call E({'maxwidth': 20})
set invru
call V()
setglobal ru&
call E({'winid': win_getid()})
enew
set noru
call MK()
set nomodifiable
call E({'maxwidth': 20})
set sloc&
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

split
call MK()
set stl=%#Error#x%*
call E({'maxwidth': 20})
set stl=%#Error#x%*
echo nvim_eval_statusline('%P|%l,%c%V', {})
set busy=-1
call E({'maxwidth': 20})
vsplit
echo nvim_eval_statusline('%S', {})
split
buffer 1
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=%m%r
call E({'winid': win_getid()})
set ruler?
set stl=%-5.3f|
call E({'fillchar': '-'})
setglobal stl=
setglobal stl=%m%r
set stl&
set stl=%!1
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set modified
set modified
set sloc?
call MK()
set modified
call E({'fillchar': '-'})
set stl=%#Error#x%*
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%(
set noru
normal! 5G
call E({'fillchar': '-'})
set ruf&
set ruf=%{
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%30(%l%)
call V()
set stl&
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy?
set nomodified
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruf=%l/%L
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
close
set nomodified
set sloc=x
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru&
call E({'fillchar': '-'})
setglobal stl=
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set stl=
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%{
vsplit
set ruf=
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

only
close
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%!x
call E({'maxwidth': 20})
set stl=%1*a%2*b
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set invruler
setlocal busy=2
normal! 5G
set sloc=x
set sloc=tabline
call MK()
set stl=%!1
set ruf=%!x
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%-5(%l%)
echo nvim_eval_statusline('%S', {})
set stl=%!1
call E({'maxwidth': 20})
set noruler
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ru?
call E({'maxwidth': 20})
set sloc=tabline
call E({'maxwidth': 20})
set sloc?
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noru
echo nvim_eval_statusline('%P|%l,%c%V', {})
normal! 12G3|
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ru?
set ruf=%30(%l%)
close
set stl=%!1
set busy?
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%1*a%2*b
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set sloc=statusline
set sloc=x
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf&
echo nvim_eval_statusline('%S', {})
set ru&
call E({'winid': win_getid()})
setglobal stl=
set ruf?
set ruf=%{
setglobal stl=
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=1
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ruf=%-5(%l%)
call V()
set busy=-1
set invruler
setlocal busy=2
call E({'maxwidth': 20})
setglobal ru&
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=0
call E({'winid': win_getid()})
set ruler?
setglobal stl=%m%r
call V()
normal! 12G3|
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set sloc=x
echo nvim_eval_statusline('%S', {})
set nomodifiable
split
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=0
call E({'fillchar': '-'})
only
set stl=%1*a%2*b
set stl=%(
set ruf=%!x
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=
call E()
set stl&vim
set ruf=%l/%L
call E()
set stl=%{%'%l'%}
call E()
set modified
call E()
setglobal stl=
call MK()
setglobal ru&
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=tabline
set ruf=%-5(%l%)
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=last
echo nvim_eval_statusline('%S', {})
enew
call E({'maxwidth': 20})
setglobal stl=%m%r
set noru
set noru
set ruf=%{
echo nvim_eval_statusline('%P|%l,%c%V', {})
setlocal stl=%l
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal busy=2
set noruler
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set nomodified
set ruf=%!x
call MK()
set nomodified
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=
set ruf=%!x
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%-5(%l%)
setlocal stl<
call E({'maxwidth': 20})
set sloc=last
call E({'maxwidth': 20})
vsplit
call V()
set invru
call V()
set stl=%1*a%2*b
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set nomodifiable
call MK()
set busy?
split
set noru
call E({'fillchar': '-'})
set sloc=last
set noru
set ruf=%-5(%l%)
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru&
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set sloc&
normal! 5G
call MK()
set invruler
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal busy=2
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ruf=%-5(%l%)
set noruler
set sloc=statusline
setlocal busy=2
set stl&
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%!1
call E()
only
set stl=%f
set ruf=%-5(%l%)
call E({'winid': win_getid()})
set stl=%1*a%2*b
set ruler?
call E({'fillchar': '-'})
set ruf=%{
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%-5(%l%)
set busy=1
setglobal stl=
set ru
set sloc&
call E({'maxwidth': 20})
normal! 5G
call E()
set busy=x
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%30(%l%)
call E({'maxwidth': 20})
set nomodified
echo nvim_eval_statusline('%S', {})
setglobal stl=
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf?
echo nvim_eval_statusline('%P|%l,%c%V', {})
set busy=0
call MK()
set sloc?
call E()
set sloc=last
echo nvim_eval_statusline('%S', {})
only
call E({'winid': win_getid()})
set ruf=%30(%l%)
set invru
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! G
call E({'fillchar': '-'})
split
call E({'maxwidth': 20})
set sloc=x
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=
echo nvim_eval_statusline('%P|%l,%c%V', {})
set busy?
call MK()
set stl=
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal busy=2
set busy?
set stl=
set busy=x
call MK()
set stl=%#Error#x%*
enew
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru&
call MK()
set ruf?
echo nvim_eval_statusline('%P|%l,%c%V', {})
set invru
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%{1
call E({'winid': win_getid()})
set busy=0
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl=
call E({'winid': win_getid()})
normal! 3G
call MK()
set stl=%!1
setlocal busy=2
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%f
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ruf?
echo nvim_eval_statusline('%S', {})
set noruler
set ruf=%l/%L
call E()
only
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%{1
call V()
set stl=%!1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%-5.3f|
set stl&
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%{
set stl=%f
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
setglobal stl=
call E({'winid': win_getid()})
only
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal ru&
set ruf=%!x
set stl=%1*a%2*b
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%-5.3f|
set stl&vim
normal! 5G
call V()
set ru?
call E({'winid': win_getid()})
set ruf=%!x
split
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

close
call E({'winid': win_getid()})
set nomodified
normal! 3G
call V()
set sloc=x
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=
set busy=1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 5G
set busy=0
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ruf=%!x
call E({'winid': win_getid()})
set stl=%#Error#x%*
set stl=%(
call E()
normal! 5G
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
setlocal stl<
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set nomodifiable
set ruf=%-5(%l%)
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc&
call MK()
set sloc=last
buffer 1
set busy?
set ruler?
call V()
set stl&
set stl=%{%'%l'%}
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

buffer 1
call E({'fillchar': '-'})
set stl&
set nomodified
echo nvim_eval_statusline('%S', {})
set noruler
call V()
setlocal stl=%l
call E({'winid': win_getid()})
setglobal stl=%m%r
normal! G
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

only
call E()
vsplit
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
enew
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf?
call E()
set ruf?
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruler?
call MK()
set nomodifiable
call E({'maxwidth': 20})
setlocal busy=2
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy?
call E({'maxwidth': 20})
vsplit
set ruf=%-5(%l%)
set ruf=
set ruf=%{
call E({'fillchar': '-'})
set ruf=%-5(%l%)
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%!1
call V()
set sloc=statusline
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy?
call V()
set ruf=%-5(%l%)
buffer 1
setlocal stl<
call E({'maxwidth': 20})
enew
set nomodifiable
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf?
call E()
set noruler
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
normal! 5G
call MK()
set sloc=statusline
echo nvim_eval_statusline('%S', {})
setglobal stl=%m%r
close
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal busy=2
call E()
set sloc=statusline
enew
buffer 1
call MK()
set stl=%{1
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal ru&
call MK()
set ruf=%!x
echo nvim_eval_statusline('%S', {})
set ru?
echo nvim_eval_statusline('%S', {})
set stl=%1*a%2*b
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noruler
set ruf=%30(%l%)
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ru&
call E({'maxwidth': 20})
set stl=%{1
call MK()
set busy=x
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc&
setlocal busy=2
setglobal ru&
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

vsplit
call E()
set stl=%f
set noru
set busy=1
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set noruler
call MK()
setlocal stl<
call MK()
normal! 3G
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&
call E({'maxwidth': 20})
only
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

close
echo nvim_eval_statusline('%S', {})
close
call E({'winid': win_getid()})
set noruler
set noru
set nomodifiable
setlocal stl=%l
set nomodifiable
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf?
set ruf=
call E({'maxwidth': 20})
split
set ruf=%l/%L
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%#Error#x%*
echo nvim_eval_statusline('%P|%l,%c%V', {})
set sloc=last
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=0
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ru
call MK()
set ru?
set busy=0
set busy=-1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set nomodifiable
set sloc=x
setlocal stl=
call E({'maxwidth': 20})
normal! 5G
call E({'fillchar': '-'})
set stl=
call V()
set stl=%1*a%2*b
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal busy=2
echo nvim_eval_statusline('%P|%l,%c%V', {})
setglobal ru&
set ruf=%l/%L
call E({'fillchar': '-'})
vsplit
call E({'fillchar': '-'})
only
call E({'winid': win_getid()})
set busy=x
set ru&
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! G
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
setglobal stl=%m%r
echo nvim_eval_statusline('%S', {})
set ruf=%30(%l%)
set busy=x
set stl=%{%'%l'%}
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=
set stl&
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruf?
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc?
normal! 3G
set stl=%#Error#x%*
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%!1
call E()
setlocal stl=%l
call MK()
set sloc&
echo nvim_eval_statusline('%P|%l,%c%V', {})
normal! 5G
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&
call E()
set ruf=%!x
set sloc=last
call E({'maxwidth': 20})
set stl=%1*a%2*b
call E({'fillchar': '-'})
set stl=%)
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=-1
echo nvim_eval_statusline('%S', {})
set stl=%{1
normal! 5G
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set invruler
call E()
set noruler
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set busy=-1
set stl=%1*a%2*b
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%1*a%2*b
echo nvim_eval_statusline('%S', {})
set stl=%1*a%2*b
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noruler
call V()
set ru
setlocal busy=2
set stl=%-5.3f|
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%l/%L
call E({'winid': win_getid()})
set ru
call V()
set ruf=%30(%l%)
vsplit
echo nvim_eval_statusline('%P|%l,%c%V', {})
set nomodified
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruler?
call V()
normal! 12G3|
call V()
set ruf=%!x
set ru?
call E()
set ru?
call E({'winid': win_getid()})
split
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%(
split
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 12G3|
call E({'winid': win_getid()})
set ruf=%-5(%l%)
setglobal ru&
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl=%l
set nomodified
set ruf=%-5(%l%)
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&
call V()
set busy?
call E({'maxwidth': 20})
set stl=%1*a%2*b
set ruf=%!x
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

enew
echo nvim_eval_statusline('%S', {})
set ru?
call E({'fillchar': '-'})
setlocal stl=%l
call E({'winid': win_getid()})
set sloc=tabline
call E({'maxwidth': 20})
set stl=%#Error#x%*
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
normal! G
set nomodifiable
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru
call E({'fillchar': '-'})
set ruf=%-5(%l%)
enew
call E({'winid': win_getid()})
close
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=
call MK()
set invruler
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=x
setglobal ru&
call E({'maxwidth': 20})
set nomodifiable
call E()
normal! G
call E({'fillchar': '-'})
set ruf?
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru
call V()
set ruf?
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set invru
enew
set stl=%-5.3f|
call E({'winid': win_getid()})
set modified
call E({'maxwidth': 20})
set busy=x
call E()
normal! 5G
set ru
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

only
normal! 12G3|
call E({'winid': win_getid()})
set stl=%)
set ruler?
call E({'fillchar': '-'})
set noru
echo nvim_eval_statusline('%S', {})
setlocal stl=
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noruler
call E({'maxwidth': 20})
normal! G
call E({'maxwidth': 20})
set busy=-1
set noru
call V()
set ruf&
call E({'fillchar': '-'})
set ruf=%!x
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%1*a%2*b
call E({'winid': win_getid()})
set nomodifiable
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal ru&
call E()
vsplit
call V()
set ru&
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 12G3|
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set stl=%)
set ru&
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl=%l
call E()
setlocal stl=%l
set noruler
call E()
set ruler?
call E()
set sloc?
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set nomodified
set stl=%(
set noru
set sloc=last
split
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&
set stl=%1*a%2*b
set ruf=%l/%L
call E({'winid': win_getid()})
split
call MK()
close
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set modified
set ru&
set busy=1
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set stl&
set sloc&
set ruf=%-5(%l%)
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%-5.3f|
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set invruler
set sloc&
echo nvim_eval_statusline('%P|%l,%c%V', {})
set sloc=statusline
call E()
set stl=
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=
call E({'fillchar': '-'})
set stl=%-5.3f|
set stl=%(
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 5G
echo nvim_eval_statusline('%P|%l,%c%V', {})
set modified
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 3G
echo nvim_eval_statusline('%P|%l,%c%V', {})
set noru
call E({'fillchar': '-'})
set stl=%1*a%2*b
normal! 5G
set ruf=%{
call E()
set ruf?
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%-5(%l%)
echo nvim_eval_statusline('%P|%l,%c%V', {})
set invruler
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 3G
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set stl=%(
set busy=1
set stl=%1*a%2*b
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set stl=%{%'%l'%}
set stl&
set ru&
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=x
call E({'maxwidth': 20})
normal! 12G3|
call E()
set nomodifiable
echo nvim_eval_statusline('%S', {})
set nomodifiable
call E({'fillchar': '-'})
setglobal stl=
call E({'maxwidth': 20})
set ruf=%!x
set ruf=%!x
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=statusline
call E({'maxwidth': 20})
set invruler
echo nvim_eval_statusline('%S', {})
set stl=%#Error#x%*
call E({'maxwidth': 20})
set stl&vim
call MK()
set modified
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 3G
call E()
set ruf=%-5(%l%)
set ruf=%l/%L
normal! G
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=
call V()
set busy=0
echo nvim_eval_statusline('%S', {})
set ruf=%!x
call E({'winid': win_getid()})
set stl=%f
normal! G
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set invru
set busy?
set nomodified
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruf=%30(%l%)
setlocal stl<
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%30(%l%)
close
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal ru&
call E()
set ru&
set ruf=
call E({'maxwidth': 20})
setlocal stl=%l
set ruf=%{
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set busy=0
call V()
set invruler
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%1*a%2*b
setlocal busy=2
normal! 3G
set stl=%!1
echo nvim_eval_statusline('%P|%l,%c%V', {})
setglobal stl=
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=-1
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruf&
call MK()
set busy=-1
call MK()
set ruf=%l/%L
call V()
set sloc=statusline
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noruler
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl&
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noru
set stl=%f
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noru
echo nvim_eval_statusline('%S', {})
set sloc=tabline
only
set stl&
set ruf?
call E()
normal! 3G
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%30(%l%)
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set busy=-1
call E({'maxwidth': 20})
set sloc=last
echo nvim_eval_statusline('%P|%l,%c%V', {})
set noruler
setlocal stl=
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ru&
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%{
call MK()
split
echo nvim_eval_statusline('%S', {})
normal! 3G
set nomodified
call E({'winid': win_getid()})
set stl=%-5.3f|
call E({'winid': win_getid()})
set sloc=x
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 12G3|
buffer 1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

enew
call V()
set sloc?
set stl=%#Error#x%*
echo nvim_eval_statusline('%S', {})
only
set ruf=%{
set stl=%f
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

close
call E({'fillchar': '-'})
setlocal stl=
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=x
call E()
set nomodifiable
call V()
setlocal stl=%l
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ruf&
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=x
set stl=
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf?
call E({'maxwidth': 20})
set ruf=%{
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy?
call MK()
set stl=%)
call E({'winid': win_getid()})
set ruf=%-5(%l%)
echo nvim_eval_statusline('%S', {})
set ruf=
set ruf=%{
call V()
set stl=%(
call E({'maxwidth': 20})
set ruler?
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&vim
set invruler
set stl=%{%'%l'%}
call E({'winid': win_getid()})
set noruler
setglobal ru&
call E({'fillchar': '-'})
set ruf=%!x
call E({'maxwidth': 20})
set sloc=tabline
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=-1
call MK()
vsplit
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! G
set stl=%{1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=tabline
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set stl&vim
vsplit
setglobal stl=%m%r
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc&
set ruf=%30(%l%)
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal ru&
call E({'winid': win_getid()})
set stl&
set sloc=x
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ru&
call E()
buffer 1
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru&
call E({'winid': win_getid()})
normal! 5G
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

enew
call E({'fillchar': '-'})
set ruf=
call MK()
normal! G
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set busy?
call E()
set ruf=%!x
call V()
set ruler?
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%{1
set stl&
call E({'maxwidth': 20})
close
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%(
call E({'maxwidth': 20})
set stl=%f
set ruf=%{
call E({'winid': win_getid()})
set ruf=%!x
echo nvim_eval_statusline('%S', {})
set ru&
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=last
set ruf=%30(%l%)
echo nvim_eval_statusline('%S', {})
set ruf=%30(%l%)
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%1*a%2*b
call V()
set stl=%f
set invru
set ru
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%l/%L
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set sloc=last
set invruler
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
setlocal stl<
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf&
call E({'fillchar': '-'})
setlocal busy=2
set ruler?
set ruf=%30(%l%)
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%!x
echo nvim_eval_statusline('%S', {})
setglobal stl=%m%r
call E({'winid': win_getid()})
set noru
buffer 1
call E({'winid': win_getid()})
split
call MK()
set ruler?
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%-5.3f|
echo nvim_eval_statusline('%S', {})
split
call E()
set invru
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
buffer 1
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=x
only
call MK()
set sloc=x
echo nvim_eval_statusline('%S', {})
set stl=%1*a%2*b
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set stl&vim
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=x
call E({'maxwidth': 20})
set busy=x
set sloc=tabline
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl<
call E({'fillchar': '-'})
normal! 5G
set busy=1
call MK()
set stl=%#Error#x%*
call E()
enew
set ruf=%l/%L
call E({'maxwidth': 20})
only
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noru
echo nvim_eval_statusline('%S', {})
set ruf=%l/%L
call E({'maxwidth': 20})
set stl=%)
set noruler
call E({'maxwidth': 20})
normal! 12G3|
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&vim
set stl=%!1
setglobal ru&
call V()
split
call E({'fillchar': '-'})
set ru?
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set modified
call E({'winid': win_getid()})
set nomodifiable
set nomodified
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=%m%r
normal! 3G
set ruf=%{
call E({'winid': win_getid()})
set stl=%)
call E()
set modified
call E({'winid': win_getid()})
set nomodified
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=last
call MK()
set ruf?
call V()
set stl&vim
set sloc=x
set nomodifiable
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy?
call E({'winid': win_getid()})
set invruler
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ruf=%-5(%l%)
call E({'maxwidth': 20})
set stl=%{%'%l'%}
set ruf=
call MK()
set sloc?
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%30(%l%)
set sloc=statusline
call MK()
set stl=%-5.3f|
set stl=%)
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set noru
echo nvim_eval_statusline('%S', {})
set sloc=statusline
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru
call E()
set ruf=%30(%l%)
echo nvim_eval_statusline('%P|%l,%c%V', {})
setglobal stl=
call V()
set noru
set modified
call V()
setlocal stl<
close
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=
only
set stl=%f
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

vsplit
set sloc=tabline
setglobal stl=
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%-5.3f|
echo nvim_eval_statusline('%P|%l,%c%V', {})
set busy=1
normal! 12G3|
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%!1
vsplit
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%!x
call V()
set sloc?
call V()
set ruf=%{
set noruler
set ruf=
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%f
set invru
set busy=x
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc?
normal! 5G
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ruf=%-5(%l%)
call V()
set stl=%-5.3f|
set nomodified
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%l/%L
set sloc=x
set ruf=%-5(%l%)
set stl=%{1
call E({'winid': win_getid()})
set stl=%#Error#x%*
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru
set stl=%!1
call E({'maxwidth': 20})
set stl=%!1
call E()
set invru
call V()
set sloc?
set ruler?
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%-5(%l%)
set noruler
set stl=%-5.3f|
setlocal stl=%l
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

close
echo nvim_eval_statusline('%S', {})
setglobal stl=%m%r
call V()
set modified
normal! 3G
call MK()
set stl=
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=-1
call E({'fillchar': '-'})
set nomodifiable
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%)
call E({'fillchar': '-'})
normal! 5G
call MK()
set ruf=
set stl=%1*a%2*b
echo nvim_eval_statusline('%S', {})
set stl&vim
call V()
close
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

only
set stl=%!1
setlocal stl=%l
normal! 5G
call E()
setglobal ru&
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&vim
call V()
normal! G
set busy=-1
call E({'maxwidth': 20})
set nomodifiable
call V()
set stl=%#Error#x%*
call V()
set ruf=%l/%L
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=statusline
echo nvim_eval_statusline('%S', {})
normal! 5G
call E({'winid': win_getid()})
set invruler
normal! 3G
set ru?
set ru
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=%m%r
call V()
set ruf=%30(%l%)
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=
call E()
set stl=%f
call MK()
set modified
call V()
set ruf&
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%)
setglobal ru&
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruf=%30(%l%)
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%l/%L
call MK()
set ruf=%30(%l%)
call V()
split
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl=%l
set busy=1
call E()
enew
call E({'winid': win_getid()})
set sloc=x
set ruf=%-5(%l%)
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf&
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
normal! 5G
setglobal stl=
call MK()
close
close
set sloc=statusline
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru
call E({'maxwidth': 20})
set ruf=%-5(%l%)
call MK()
set ruf=%30(%l%)
call V()
set sloc&
close
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&vim
set sloc=tabline
set busy=1
set stl=%{%'%l'%}
setlocal stl<
call E({'winid': win_getid()})
set invruler
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%f
call E({'maxwidth': 20})
close
set sloc?
call E({'fillchar': '-'})
set stl=%f
set sloc=tabline
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%{%'%l'%}
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set stl=%)
set busy?
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set stl=%{%'%l'%}
set nomodifiable
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=1
call E({'winid': win_getid()})
normal! 3G
echo nvim_eval_statusline('%S', {})
setlocal stl=%l
call E({'fillchar': '-'})
normal! 5G
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%l/%L
call E({'maxwidth': 20})
set modified
echo nvim_eval_statusline('%S', {})
setlocal busy=2
setglobal stl=
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

close
vsplit
set sloc=x
call V()
set stl=%f
echo nvim_eval_statusline('%S', {})
set nomodified
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

enew
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set sloc?
echo nvim_eval_statusline('%S', {})
set busy=x
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruler?
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set stl=%-5.3f|
call E({'fillchar': '-'})
set busy?
set sloc=statusline
call V()
set ruf=%30(%l%)
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set invruler
set stl=%f
call E({'fillchar': '-'})
set invruler
call E()
close
call E()
buffer 1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=x
set invruler
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ru&
set ruf=
set ru?
call V()
set stl=%!1
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc&
set ruf=
call E()
set busy=1
set busy?
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%-5.3f|
call V()
setlocal stl=%l
setlocal stl<
call E({'maxwidth': 20})
set noruler
call MK()
set ruf=%-5(%l%)
set invru
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=tabline
set sloc=x
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%#Error#x%*
call E({'fillchar': '-'})
set sloc=last
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set invru
set nomodified
set stl&
set stl=%f
call E({'winid': win_getid()})
vsplit
echo nvim_eval_statusline('%S', {})
set sloc=statusline
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set nomodifiable
call E({'winid': win_getid()})
set busy=x
call E({'fillchar': '-'})
set ruler?
set stl&vim
set noru
enew
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 5G
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ru?
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set busy?
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

close
set ruf=%!x
call MK()
normal! 3G
call E({'maxwidth': 20})
split
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
setlocal stl=
echo nvim_eval_statusline('%S', {})
set nomodified
call MK()
only
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=
call E({'maxwidth': 20})
normal! 5G
call V()
set stl=%#Error#x%*
echo nvim_eval_statusline('%P|%l,%c%V', {})
setlocal busy=2
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ru
set ruf=
set stl=%#Error#x%*
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%(
echo nvim_eval_statusline('%P|%l,%c%V', {})
buffer 1
echo nvim_eval_statusline('%S', {})
set busy=0
set stl=%{%'%l'%}
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl=%l
set invru
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc?
call E({'maxwidth': 20})
close
call V()
buffer 1
set busy=-1
echo nvim_eval_statusline('%S', {})
set nomodified
call E({'maxwidth': 20})
set stl=%(
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%(
call E({'maxwidth': 20})
normal! 12G3|
setglobal stl=
call E()
set invru
call MK()
set ruf=%{
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&
call E({'winid': win_getid()})
set invruler
set ruf=
set stl=%{%'%l'%}
call E({'winid': win_getid()})
set nomodified
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set modified
set nomodifiable
call E({'maxwidth': 20})
set nomodifiable
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 12G3|
setlocal stl<
call MK()
set ru
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
normal! 12G3|
call E({'winid': win_getid()})
set invruler
call E({'maxwidth': 20})
set ruf=%30(%l%)
set sloc?
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 5G
setglobal stl=%m%r
set ru&
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=last
call MK()
set invru
call E({'fillchar': '-'})
set noru
normal! 12G3|
close
normal! 3G
call MK()
set ru?
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%-5.3f|
set ru
call E({'fillchar': '-'})
set busy=0
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set sloc=statusline
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf?
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruler?
call E()
setglobal ru&
call V()
split
setglobal stl=%m%r
call E({'winid': win_getid()})
set busy=1
set ruf=%!x
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 3G
echo nvim_eval_statusline('%P|%l,%c%V', {})
set nomodifiable
only
setglobal stl=%m%r
call E({'maxwidth': 20})
set invru
echo nvim_eval_statusline('%P|%l,%c%V', {})
buffer 1
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf&
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
buffer 1
call V()
set nomodified
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=x
call E({'winid': win_getid()})
set nomodifiable
only
call E({'maxwidth': 20})
setlocal stl=
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal busy=2
set stl=
set ruf=
set invru
set stl=%(
setglobal stl=
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%!1
call E()
set sloc=tabline
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noruler
call V()
set ruf=%-5(%l%)
set sloc=x
set ruf=
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%#Error#x%*
echo nvim_eval_statusline('%S', {})
set stl=%-5.3f|
call V()
vsplit
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ru?
echo nvim_eval_statusline('%S', {})
set stl=%1*a%2*b
call E({'maxwidth': 20})
set busy=0
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

only
call MK()
set busy?
vsplit
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 3G
set stl=%1*a%2*b
echo nvim_eval_statusline('%P|%l,%c%V', {})
set sloc=x
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=x
enew
call E({'maxwidth': 20})
set busy=-1
set stl=%)
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=x
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%#Error#x%*
call E()
set ruf=%{
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru?
set sloc=x
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&
set stl=
call MK()
set invru
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl=
echo nvim_eval_statusline('%P|%l,%c%V', {})
set sloc&
echo nvim_eval_statusline('%P|%l,%c%V', {})
vsplit
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru&
echo nvim_eval_statusline('%S', {})
set ru?
call E({'maxwidth': 20})
set ruf?
call E({'maxwidth': 20})
set nomodifiable
set sloc?
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! G
set busy=x
call MK()
set nomodified
set stl=%(
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 5G
set ru&
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%)
set invruler
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set modified
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%30(%l%)
close
call E({'maxwidth': 20})
set invru
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

only
set invruler
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set stl=%(
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

close
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ru&
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%-5(%l%)
set busy=1
set sloc=statusline
set ru?
call E({'winid': win_getid()})
set ruf=%30(%l%)
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=last
set stl=%(
set ruf=%{
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=x
call E({'maxwidth': 20})
close
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%-5.3f|
call E({'winid': win_getid()})
set ru?
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set nomodified
call MK()
set noru
call MK()
set busy=0
echo nvim_eval_statusline('%S', {})
set stl=%#Error#x%*
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 5G
set sloc&
call V()
set busy=0
set ruf=%{
set invruler
echo nvim_eval_statusline('%P|%l,%c%V', {})
set sloc?
set stl&vim
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf&
call E()
set ruf=%{
call E({'fillchar': '-'})
normal! 3G
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%#Error#x%*
call E({'maxwidth': 20})
set stl=%f
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%-5.3f|
set ruf=%{
echo nvim_eval_statusline('%P|%l,%c%V', {})
setlocal stl=%l
set stl&vim
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set busy=x
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%{%'%l'%}
set stl=
set ru&
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! G
set noruler
call E()
buffer 1
setglobal stl=%m%r
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%#Error#x%*
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

enew
call E({'winid': win_getid()})
set stl=%-5.3f|
setglobal stl=%m%r
call E({'winid': win_getid()})
set busy=0
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

only
call E({'winid': win_getid()})
set noru
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%1*a%2*b
echo nvim_eval_statusline('%S', {})
set stl=%{1
set ruf=%!x
call E()
set busy=x
set sloc&
call E({'winid': win_getid()})
set sloc=x
set stl=%#Error#x%*
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! G
set busy=-1
call E({'fillchar': '-'})
set ru?
echo nvim_eval_statusline('%S', {})
set ruf=%{
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
normal! 3G
call E()
close
set ruf=%{
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=x
call E({'fillchar': '-'})
set ruf?
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=%m%r
call E()
set stl&vim
call E({'maxwidth': 20})
set ru&
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=x
echo nvim_eval_statusline('%P|%l,%c%V', {})
set nomodified
set stl=%1*a%2*b
call MK()
set ruf=
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=statusline
call V()
set sloc&
call MK()
set stl=%(
call E({'winid': win_getid()})
setlocal stl=
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noruler
call E({'winid': win_getid()})
set ruler?
set stl=%1*a%2*b
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%30(%l%)
echo nvim_eval_statusline('%S', {})
set stl=
call E({'maxwidth': 20})
only
call V()
set busy=x
call E()
only
echo nvim_eval_statusline('%S', {})
set sloc=x
echo nvim_eval_statusline('%S', {})
set stl=%)
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&
echo nvim_eval_statusline('%P|%l,%c%V', {})
set nomodifiable
call E({'maxwidth': 20})
set invru
call E({'fillchar': '-'})
setglobal stl=%m%r
setlocal stl<
set noru
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=-1
call E({'fillchar': '-'})
set busy=-1
echo nvim_eval_statusline('%P|%l,%c%V', {})
setlocal stl=%l
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ruf=%l/%L
call V()
set sloc&
set sloc=last
call MK()
set stl=
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noru
call V()
set ruf=%30(%l%)
call E({'maxwidth': 20})
set ru?
call E({'fillchar': '-'})
set sloc&
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set sloc=last
call V()
set noruler
set ruler?
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set nomodifiable
call E()
set invruler
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ruf?
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%l/%L
echo nvim_eval_statusline('%S', {})
set invru
call V()
set sloc=statusline
set ru&
call E({'maxwidth': 20})
set ruf=%-5(%l%)
call E()
set ruf=%30(%l%)
set stl=%#Error#x%*
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&vim
set busy=-1
call MK()
set modified
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set sloc&
set busy=0
call V()
set sloc=last
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=tabline
call MK()
set modified
call E()
setlocal stl=%l
set ruf&
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set modified
set noru
set busy?
call E()
set stl=%{1
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru
setlocal stl=%l
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=1
setglobal ru&
call E({'fillchar': '-'})
set noruler
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%{%'%l'%}
call E({'winid': win_getid()})
set stl=%f
set ruf=%!x
set stl=%1*a%2*b
set invru
set stl=
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%30(%l%)
call MK()
set ruf=%-5(%l%)
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=1
call E({'winid': win_getid()})
set ru
call E()
normal! 12G3|
call E({'fillchar': '-'})
set nomodifiable
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=last
call E()
set stl&
echo nvim_eval_statusline('%S', {})
set ruf=%l/%L
call E({'maxwidth': 20})
set stl=%1*a%2*b
echo nvim_eval_statusline('%S', {})
set stl=%{%'%l'%}
set stl=%#Error#x%*
set stl=%{%'%l'%}
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&vim
call E({'maxwidth': 20})
set busy=1
call E({'fillchar': '-'})
set nomodifiable
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set nomodified
call E({'winid': win_getid()})
setlocal busy=2
call E()
set stl&vim
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

buffer 1
set ruler?
call E({'winid': win_getid()})
set ruf=%-5(%l%)
normal! 3G
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
setlocal stl=%l
call MK()
set stl=%(
call E()
setglobal ru&
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=x
set ruf=%l/%L
call V()
set stl&vim
call E({'winid': win_getid()})
normal! 5G
set stl=%(
setglobal stl=%m%r
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%-5.3f|
set noruler
set stl=%-5.3f|
only
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&vim
call E({'fillchar': '-'})
split
call E({'maxwidth': 20})
set busy=0
call V()
setglobal stl=%m%r
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc?
call E({'fillchar': '-'})
set busy=0
normal! 12G3|
call E({'winid': win_getid()})
setlocal stl<
call E({'winid': win_getid()})
set busy=0
echo nvim_eval_statusline('%S', {})
normal! 5G
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=x
call E({'fillchar': '-'})
only
set invruler
call V()
set stl=%f
set stl=%1*a%2*b
set sloc=last
call MK()
set invruler
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%!x
call E()
set invruler
setlocal stl<
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy?
set nomodifiable
call E()
set stl=
call E({'maxwidth': 20})
setglobal ru&
call V()
setlocal busy=2
call E({'winid': win_getid()})
enew
call E({'maxwidth': 20})
set sloc=last
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl<
set ruf=%l/%L
set noru
call MK()
set ruf?
echo nvim_eval_statusline('%S', {})
set stl=
set busy=1
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=x
call E()
set busy=x
call MK()
set sloc=tabline
call E({'winid': win_getid()})
set ruf=%!x
call E({'fillchar': '-'})
set stl=%-5.3f|
setlocal busy=2
buffer 1
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set nomodifiable
set modified
call V()
set ruf?
set stl=%-5.3f|
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%)
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru?
echo nvim_eval_statusline('%S', {})
set stl=%{1
call E({'maxwidth': 20})
set ruf&
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%1*a%2*b
set ruf=%l/%L
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 12G3|
call E()
set noruler
set stl=%!1
echo nvim_eval_statusline('%S', {})
buffer 1
call E({'fillchar': '-'})
set stl=%f
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc?
echo nvim_eval_statusline('%P|%l,%c%V', {})
set busy=-1
set busy=-1
call E()
setglobal stl=%m%r
call V()
setglobal stl=
call E({'winid': win_getid()})
set busy=x
echo nvim_eval_statusline('%S', {})
normal! 5G
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal busy=2
set sloc=x
echo nvim_eval_statusline('%S', {})
set stl=%f
call E({'maxwidth': 20})
buffer 1
call E({'fillchar': '-'})
set stl=%!1
call E({'fillchar': '-'})
set sloc=last
call E({'maxwidth': 20})
set stl&
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=-1
set ru&
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noru
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set stl=%(
call E({'winid': win_getid()})
set stl=%!1
call MK()
set stl=%)
call E({'fillchar': '-'})
set invruler
call E({'fillchar': '-'})
normal! 12G3|
call E({'maxwidth': 20})
set stl=%f
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=-1
call MK()
setglobal stl=%m%r
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&
setlocal busy=2
set sloc=tabline
call E()
set ru
set stl=%1*a%2*b
call E({'fillchar': '-'})
set nomodifiable
call E({'maxwidth': 20})
set busy?
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=1
set ru?
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setglobal stl=%m%r
call E({'fillchar': '-'})
set ruf&
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc?
echo nvim_eval_statusline('%S', {})
close
set sloc&
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%{
set ru
setglobal ru&
echo nvim_eval_statusline('%P|%l,%c%V', {})
set sloc=x
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noruler
set ru?
call E({'winid': win_getid()})
set ru
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 3G
call E({'winid': win_getid()})
close
call V()
normal! 3G
normal! 12G3|
call E({'winid': win_getid()})
set ruf=%l/%L
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru
set ruf=%l/%L
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=last
set sloc=statusline
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru?
set ruf=%{
set sloc=last
set invruler
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%1*a%2*b
call E({'fillchar': '-'})
set stl&vim
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl&vim
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set ruler?
set ruf=%l/%L
call MK()
set noruler
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru&
set ru
echo nvim_eval_statusline('%S', {})
set noruler
call E({'maxwidth': 20})
set modified
call MK()
set ruf=
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=
set ruf&
call E({'maxwidth': 20})
set ru?
echo nvim_eval_statusline('%P|%l,%c%V', {})
setlocal stl=
call V()
set ruler?
set stl=%!1
call E()
set ruf=%l/%L
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=
call E()
set ruf=
echo nvim_eval_statusline('%S', {})
setlocal busy=2
set stl=%-5.3f|
echo nvim_eval_statusline('%P|%l,%c%V', {})
setglobal stl=
call MK()
normal! 5G
echo nvim_eval_statusline('%S', {})
set ruf?
call E({'winid': win_getid()})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set invru
only
setlocal stl=
set ruf=%30(%l%)
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%1*a%2*b
normal! 12G3|
set sloc&
setlocal stl<
close
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=0
normal! 12G3|
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%)
call E({'fillchar': '-'})
set modified
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%)
call E()
set nomodifiable
call E({'fillchar': '-'})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru&
call E({'maxwidth': 20})
normal! 12G3|
set sloc=last
call MK()
set stl&vim
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%)
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal busy=2
set ruf=%30(%l%)
call E({'maxwidth': 20})
normal! G
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=1
set sloc=statusline
call E({'maxwidth': 20})
only
set stl=%#Error#x%*
call E({'maxwidth': 20})
split
normal! G
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru&
call V()
set ruf=
set sloc&
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%1*a%2*b
set ru
close
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

enew
echo nvim_eval_statusline('%S', {})
setlocal stl=%l
call E({'maxwidth': 20})
normal! 5G
call E({'maxwidth': 20})
close
set ruler?
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
buffer 1
set busy=1
echo nvim_eval_statusline('%P|%l,%c%V', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set sloc=last
echo nvim_eval_statusline('%S', {})
close
buffer 1
call E()
setglobal ru&
call MK()
set stl=%1*a%2*b
set ru&
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl<
call MK()
setlocal busy=2
call E({'maxwidth': 20})
set sloc=tabline
set ruf=%!x
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set invru
set busy=-1
normal! 5G
call E({'winid': win_getid()})
set busy=1
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! G
call E({'winid': win_getid()})
set invru
set stl=%f
echo nvim_eval_statusline('%S', {})
set busy?
set stl=%{1
call E({'maxwidth': 20})
set stl=%1*a%2*b
call E({'maxwidth': 20})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=0
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruf=
call V()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 3G
set stl=%{%'%l'%}
set nomodified
call MK()
set stl=%{%'%l'%}
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%l/%L
echo nvim_eval_statusline('%S', {})
set ruf?
call E()
setlocal stl<
call E({'winid': win_getid()})
set invruler
call E({'maxwidth': 20})
set sloc?
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set nomodified
call V()
close
call E({'fillchar': '-'})
set stl=
call E()
set ruler?
setlocal stl=
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
setlocal busy=2
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set busy=1
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy?
call E({'fillchar': '-'})
set sloc=tabline
echo nvim_eval_statusline('%S', {})
set ru
setglobal stl=
call MK()
enew
echo nvim_eval_statusline('%P|%l,%c%V', {})
setlocal stl=%l
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy=x
call V()
set stl=%)
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
split
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
set sloc=statusline
call MK()
set busy=1
set ruf=
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&vim
call E({'maxwidth': 20})
set ruf=%-5(%l%)
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

vsplit
echo nvim_eval_statusline('%S', {})
set stl=%#Error#x%*
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl=%)
call MK()
set sloc&
call E({'fillchar': '-'})
set sloc=statusline
call V()
set busy=x
set ruf=
echo nvim_eval_statusline('%P|%l,%c%V', {})
normal! 12G3|
set noru
echo nvim_eval_statusline('%S', {})
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

enew
call MK()
set sloc=statusline
set busy=x
only
echo nvim_eval_statusline('%S', {})
set ruf=
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruler?
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set stl&
call MK()
set busy=-1
set ruf=%-5(%l%)
call MK()
set stl=%{%'%l'%}
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

setlocal stl=%l
call E()
set sloc&
call E({'winid': win_getid()})
normal! 3G
call E({'fillchar': '-'})
normal! 3G
call E({'fillchar': '-'})
set ru&
normal! 5G
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ruf=%!x
set stl=%-5.3f|
call E({'maxwidth': 20})
set ru&
echo nvim_eval_statusline('%S', {})
normal! 3G
call MK()
enew
echo nvim_eval_statusline('%P|%l,%c%V', {})
set stl=%1*a%2*b
call V()
set stl=%f
call E()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set noru
set invru
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
buffer 1
call MK()
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

normal! 3G
set ruf&
call E({'winid': win_getid()})
set sloc=tabline
echo nvim_eval_statusline('%P|%l,%c%V', {})
set ruf=%-5(%l%)
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set busy?
set ruf?
call E({'maxwidth': 20})
setlocal stl=
echo nvim_eval_statusline('%P|%l,%c%V', {})
set busy=0
call V()
call E()
"---
call writefile(map(range(1, 40), '"line " . v:val . (v:val % 3 == 0 ? "\ttab" : "")'), 'f.zzz')
edit f.zzz
function! E(...) abort
  let o = a:0 ? a:1 : {}
  try
    let r = nvim_eval_statusline(&stl, extend({'highlights': v:true, 'maxwidth': 60}, o))
    echo string(r.str) . ' | ' . r.width . ' | ' . join(map(copy(r.highlights), {_, h -> h.start . ':' . h.group}), ' ')
  catch
    echo '!!' v:exception
  endtry
endfunction
function! MK() abort
  call mkdir('vd', 'p')
  set viewdir=vd
  silent mkview 1
  echo filter(readfile(glob('vd/*')[0]), 'v:val =~# "stl\|ruf\|sloc\|busy\|statusline\|ruler"')
  call delete('vd', 'rf')
endfunction
let g:def = &g:stl
function! N(s) abort
  return a:s ==# g:def ? 'DEF' : a:s
endfunction
function! V() abort
  echo 'stl=' . string(N(&stl)) . ' g=' . string(N(&g:stl)) . ' l=' . string(N(&l:stl)) . ' ru=' . &ru . ' ruf=' . string(&ruf) . ' sloc=' . &sloc . ' busy=' . &busy
endfunction

set ru?
set stl=%{1
call V()
setlocal busy=2
call V()
set stl=%(
echo nvim_eval_statusline('%-10.S|', {'maxwidth': 30})
call V()
call E()
"---
call writefile(['const s:m = {"a": 1}', 'let s:n = 5', 'function! F()', '  return get(s:m, "a") + s:n', 'endfunction', 'function! s:H()', '  return s:n * 2', 'endfunction', 'function! G()', '  return s:H() + <SID>H()', 'endfunction'], 'x.vim')
source x.vim
echo F() G()
set statusline=%{%F()%}
echo nvim_eval_statusline(&stl, {}).str
echo map([1, 2], {_, v -> F() + v})
"---
call writefile(['let s:v = 7', 'function! W()', '  let s:v += 1', '  return s:v', 'endfunction'], 'y.vim')
source y.vim
call writefile(['let s:v = 100'], 'z.vim')
source z.vim
echo W() W()
echo exists('s:v')
