
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
5
split b.txt
8
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
vsplit b.txt
wincmd l
3
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
vsplit c.txt
wincmd j
vsplit a.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
split c.txt
wincmd k
wincmd k
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
vsplit b.txt
split c.txt
wincmd l
split a.txt
wincmd h
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split
split
split
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
resize 5
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
vsplit b.txt
vertical resize 20
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
vsplit c.txt
resize 4
wincmd l
vertical resize 10
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop-=winsize
edit a.txt
split b.txt
resize 5
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop+=resize
edit a.txt
split b.txt
resize 5
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop+=winpos
edit a.txt
split b.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop+=skiprtp
edit a.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
tabnew b.txt
tabnew c.txt
tabnext 1
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
tabnew b.txt
split c.txt
tabnew
tabnext 2
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
tabnew b.txt
tabnew c.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop-=tabpages
edit a.txt
tabnew b.txt
split c.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set stal=1
edit a.txt
tabnew b.txt
vsplit c.txt
tabnext 1
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
tabnew
tabnew b.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
tabedit a.txt
tabedit b.txt
4
tabnext 1
6
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
edit b.txt
edit c.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop-=buffers
edit a.txt
edit b.txt
edit c.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set hidden
edit a.txt
edit b.txt
9
edit c.txt
buffer 2
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
edit b.txt
edit #
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
edit c.txt
wincmd j
edit #
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
badd b.txt
split c.txt
bdelete 1
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
enew
split b.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
enew
split b.txt
set ssop-=blank
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split
enew
setlocal buftype=nofile
file scratchname
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split
enew
setlocal buftype=nofile
set ssop-=blank
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split
enew
setlocal buftype=nofile
file scratchname
wincmd k
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
set nobuflisted
split b.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
set ssop-=blank
wincmd j
enew
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
args a.txt b.txt c.txt
next
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
args a.txt b.txt c.txt
next
next
split
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
args a.txt b.txt c.txt
split
next
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
args a.txt b.txt c.txt
split
arglocal
argdelete a.txt
next
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
arglocal c.txt sub/d.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
arglocal c.txt sub/d.txt
lcd sub
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop-=curdir
args a.txt b.txt
split
arglocal b.txt
args! a.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
args a.txt b.txt
tabnew
args c.txt
tabnext 1
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
args a.txt b.txt c.txt
tabnew
next
tabnext 1
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
args a.txt b.txt c.txt
edit b.txt
split
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
args a.txt b.txt c.txt
next
edit c.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
args a.txt
argadd b.txt
argdelete a.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
3,5fold
10,15fold
12,13fold
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
3,5fold
10,15fold
12,13fold
normal! zo
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
3,5fold
10,15fold
12,13fold
11
normal! zc
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split
3,5fold
wincmd j
10,11fold
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop-=folds
edit a.txt
3,5fold
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
set foldmethod=indent foldlevel=1 foldcolumn=2
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
set foldmethod=marker foldmarker=<<,>> nofoldenable
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
20
normal! zt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
12
normal! zz4l
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
set nowrap
3
normal! 15|
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
normal! $
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
9
normal! 3|
wincmd j
14
normal! 5|
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
call writefile([repeat('x', 200), repeat('y', 200)], 'long.txt')
edit long.txt
set nowrap
normal! 150|
normal! zs
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
setlocal nowrap number
split b.txt
setlocal list
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
autocmd BufReadPost * setlocal ft=
set ssop+=localoptions
edit a.txt
setlocal nowrap number tabstop=4
split b.txt
setlocal list
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
autocmd BufReadPost * setlocal ft=
set ssop+=localoptions
edit a.txt
setlocal textwidth=20 shiftwidth=2 expandtab foldcolumn=1
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
autocmd BufReadPost * setlocal ft=
set ssop+=localoptions
edit a.txt
setlocal filetype=text
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
autocmd BufReadPost * setlocal ft=
set ssop+=localoptions
edit a.txt
setlocal scrolloff=3 fillchars=eob:~
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
cd sub
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit sub/d.txt
cd sub
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split sub/d.txt
lcd sub
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split sub/d.txt
lcd sub
wincmd j
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
tabnew sub/d.txt
tcd sub
tabnext 1
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
tabnew sub/d.txt
tcd sub
split
lcd ..
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split sub/d.txt
lcd sub
cd .
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop-=curdir
edit a.txt
cd sub
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop-=curdir
set ssop+=sesdir
edit a.txt
split sub/d.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop-=curdir
set ssop+=sesdir
edit sub/d.txt
cd sub
call Mk('mksession! ../s.vim')
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop-=curdir
set ssop+=sesdir
edit a.txt
split b.txt
lcd sub
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop-=curdir
edit a.txt
split sub/d.txt
lcd sub
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop-=curdir
edit a.txt
tabnew
tcd sub
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop+=sesdir
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop-=curdir ssop+=sesdir
set ssop?
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop=bogus
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop=curdir,sesdir
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop=buffers,blank
set ssop?
set ssop&
set ssop?
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
cd sub
lcd ..
split
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
cd sub
edit d.txt
edit ../a.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop+=globals
let g:Foo = 'bar'
let g:lower = 1
let g:ALLUP = 1
let g:List = [1]
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop+=globals
let g:Num = 12
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop+=globals
let g:Fl = -1.5
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop+=globals
let g:Fl2 = 2.25
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop+=globals
let g:Esc = "a\\b\"c\nd\re"
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
let g:Foo = 'bar'
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
set ssop+=globals
let g:Foo = 'bar'
let g:MyBool = v:true
let g:Dict = {}
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
autocmd SessionWritePost * echo 'written' Rep(expand('<afile>'), getcwd())
edit a.txt
split
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
autocmd SessionLoadPost * echo 'loaded' exists('SessionLoad') winnr('$')
edit a.txt
split
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
autocmd SessionLoadPre * echo 'pre' exists('SessionLoad')
edit a.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
let v:this_session = 'before'
mksession! s.vim
echo Rep(v:this_session, getcwd())
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
mksession! sub/s.vim
echo Rep(v:this_session, getcwd())
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
let v:this_session = 'before'
call Mk('mksession! nodir/s.vim')
echo v:this_session
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
mksession!
echo Rep(v:this_session, getcwd())
echo filereadable('Session.vim')
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
call Mk('mksession s.vim')
call Mk('mksession s.vim')
call Mk('mksession! s.vim')
call Mk('mksession sub')
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
let SessionLoad = 5
mksession! s.vim
echo exists('SessionLoad')
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
autocmd SessionWritePost * echo 'ok'
call Mk('mksession nodir/s.vim')
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split
mks! s.vim
echo filereadable('s.vim')
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
set hlsearch
/line
mksession! s.vim
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
/line
nohlsearch
mksession! s.vim
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
call writefile(['echo "extra"'], 'sx.vim')
mksession! s.vim
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
set shortmess=filnxtToOS
mksession! s.vim
echo &shortmess
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
set winheight=5 winwidth=20
split
vsplit
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
set winminheight=2
split
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
call setline(1, 'changed')
split b.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
enew
split a.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
enew
split
split a.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split
wincmd j
enew
file named
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
new
setlocal buftype=quickfix
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
vnew
setlocal buftype=acwrite
file acw
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
let b = bufadd('f.zzz')
call nvim_open_win(b, v:false, {'relative': 'editor', 'row': 1, 'col': 1, 'width': 10, 'height': 3})
split b.txt
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
vsplit c.txt
wincmd j
split sub/d.txt
wincmd l
split a.txt
wincmd k
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
vsplit
vsplit
vsplit
split
split
wincmd =
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
set winbar=hello
wincmd j
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
set laststatus=3
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
set laststatus=0
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
set cmdheight=3
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
set showtabline=2
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
set noequalalways
resize 3
call Ses()
call Restore()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
  endfor
endfunction
function! Lay(l) abort
  if a:l[0] ==# 'leaf'
    return fnamemodify(bufname(winbufnr(a:l[1])), ':t')
  endif
  return [a:l[0], map(copy(a:l[1]), 'Lay(v:val)')]
endfunction
function! State() abort
  echo 'tabs' tabpagenr('$') 'cur' tabpagenr() 'win' winnr() 'bufs' map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'fnamemodify(bufname(v:val), ":t")') 'args' argv()
  for t in range(1, tabpagenr('$'))
    echo 'tab' t Lay(winlayout(t)) 'cwd' Rep(getcwd(0, t), getcwd(-1))
  endfor
  for w in getwininfo()
    echo [w.tabnr, w.winnr, fnamemodify(bufname(w.bufnr), ':t'), w.height, w.width, w.topline, getcurpos(w.winid)[1:2]]
  endfor
  echo 'this' Rep(v:this_session, getcwd()) 'load' exists('SessionLoad')
endfunction
function! Mk(cmd) abort
  try
    execute a:cmd
  catch
    echo Rep(v:exception, getcwd())
  endtry
endfunction
function! Ses(...) abort
  call Mk('mksession! s.vim')
  call Show('s.vim')
endfunction
function! Restore() abort
  silent! %bwipe!
  silent! tabonly
  silent! only
  call Mk('source s.vim')
  call State()
endfunction
call writefile(map(range(1, 30), '"a line " . v:val'), 'a.txt')
call writefile(map(range(1, 30), '"b line " . v:val'), 'b.txt')
call writefile(map(range(1, 30), '"c line " . v:val'), 'c.txt')
call mkdir('sub')
call writefile(map(range(1, 30), '"d line " . v:val'), 'sub/d.txt')
set noswapfile
edit a.txt
split b.txt
set winfixheight
wincmd j
call Ses()
call Restore()
