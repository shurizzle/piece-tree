
function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mkvimrc! v.vim
call Show('v.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
call Mk('mkexrc')
call Show('.exrc')
call Mk('mkexrc')
call Mk('mkexrc!')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
call Mk('mkvimrc')
call Show('.nvimrc')
call Mk('mkvimrc')
call Mk('mkvimrc!')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
call Mk('mkexrc sub')
call Mk('mkvimrc nodir/x.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mkex! e.vim
mkv! v.vim
echo readfile('e.vim') == readfile('v.vim')[1:]
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
autocmd SessionWritePost * echo 'written'
mkexrc! e.vim
mkvimrc! v.vim
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mkexrc! e.vim
echo v:this_session == ''
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set tabstop=4
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set expandtab shiftwidth=2 nowrap
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set nonumber norelativenumber
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set number relativenumber list
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set ignorecase smartcase hlsearch incsearch
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set textwidth=70 wrapmargin=3
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set scrolloff=5 sidescrolloff=3 sidescroll=1
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set listchars=tab:>-,trail:. fillchars=vert:\|
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set shell=/bin/zsh
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set tags=./tags,tags,~/tags
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set path+=/usr/include
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set comments=b:#,fb:•
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set tags=\ a\\b\"c
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set matchpairs+=<:>
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set wildchar=<C-E>
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set wildcharm=<Tab>
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set mouse=a
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set filetype=vim
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set fileformat=dos endofline
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set cindent
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set rtp+=/tmp/x
set ssop+=options
edit a.txt
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set rtp+=/tmp/x
set ssop+=options,skiprtp
edit a.txt
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set cmdheight=2 laststatus=3 showtabline=2
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set formatoptions-=t formatoptions+=jn
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set readonly nomodifiable
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set cursorline cursorcolumn colorcolumn=80
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set tabstop=4
edit a.txt
set ssop+=options,skiprtp
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set tabstop=4 number
edit a.txt
split b.txt
set ssop+=options,skiprtp
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set ssop+=options,skiprtp
edit a.txt
setlocal tabstop=3 nonumber
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set ssop+=options,skiprtp
edit a.txt
set number
split b.txt
setlocal nonumber
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set ssop+=options,skiprtp
edit a.txt
setlocal number
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set ssop+=options,skiprtp
edit a.txt
set wrap
setlocal nowrap
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set ssop+=options,skiprtp
edit a.txt
set nowrap
setlocal wrap
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set ssop+=options,skiprtp
edit a.txt
set foldmethod=indent
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set ssop+=options,skiprtp
edit a.txt
setlocal path=/a/b,c
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set ssop+=options,skiprtp
edit a.txt
set ssop-=options ssop+=localoptions
set number
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set ssop+=options,skiprtp
edit a.txt
set ssop-=options ssop+=localoptions
set number
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
set ssop-=options
edit a.txt
set tabstop=4
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a b
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
nmap a b
xmap c d
smap e f
omap g h
imap i j
cmap k l
lmap m n
tmap o p
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
noremap a b
nnoremap c d
xnoremap e f
snoremap g h
onoremap i j
inoremap k l
cnoremap m n
lnoremap o p
tnoremap q r
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
vmap a b
vnoremap c d
map! e f
noremap! g h
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a b
nunmap a
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a b
sunmap a
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a b
xunmap a
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a b
ounmap a
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a b
vunmap a
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a b
nunmap a
sunmap a
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a b
nunmap a
ounmap a
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a b
xunmap a
ounmap a
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a b
xunmap a
sunmap a
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a b
sunmap a
ounmap a
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a b
unmap a
nmap a n
omap a o
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map! a b
cunmap a
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map! a b
iunmap a
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map <buffer> a b
map c d
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map <nowait> a b
map <silent> c d
map <expr> e 'f'
map <nowait> <silent> <expr> g 'h'
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map <unique> a b
map <script> c d
map <special> <C-e> f
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
nnoremap <script> a b
nmap <script> c d
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a <Nop>
map b <nop>
map c\ d e
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map <Space>a <Space>b
map a<Space> b
map <Space> b
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a <Space>
map b <Space>c
map c  <lt>d
map d <Bar>e
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a <lt>b>
map <lt>x y
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a b|c
map d e\|f
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map <F1> :echo<CR>
map <S-F2> x
map <C-Left> y
map <M-a> z
map <C-A> q
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map <Up> k
map <Home> 0
map <Del> x
map <BS> h
map <Tab> i
map <Esc> q
map <CR> j
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map <C-a> <C-b>
map <C-@> x
map <NL> y
map <C-J> z
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map <LeftMouse> x
map <2-LeftMouse> y
map <ScrollWheelUp> z
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map <Plug>(x) y
map z <Plug>(x)
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map <SID>x y
map z <SID>x
map w <SNR>3_x
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map é ü
map • •x
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map <M-é> x
map a €
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a b
map ab c
map abc d
map b e
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
map a b
map a c
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mapclear
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mapclear
mapclear!
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mapclear
map a b
map <C-a> c
map \x y
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mapclear
map <expr> a '"b'
map <expr> c getline('.')
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mapclear
map a :echo 'x y'<CR>
map b :s/a/b/<CR>
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mapclear
map \\ x
map "a b
map c \
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mapclear
mapclear!
abbreviate teh the
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mapclear
mapclear!
iabbrev teh the
cabbrev xx yy
noreabbrev zz ww
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mapclear
mapclear!
iabbrev <buffer> teh the
abbreviate <expr> now strftime('x')
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mapclear
mapclear!
iabbrev <script> a b
inoreabbrev <silent> c d
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mapclear
mapclear!
abbreviate a <Nop>
abbreviate b é
abbreviate c <C-A>x
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mapclear
mapclear!
iabbrev a b
iunabbrev a
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mapclear
mapclear!
abbreviate a b
cunabbrev a
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mapclear
mapclear!
abbreviate a b
abbreviate c d
abbreviate e f
mkexrc! e.vim
call Show('e.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
mapclear
mapclear!
map a b
abbreviate c d
mkvimrc! v.vim
call Show('v.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
edit a.txt
set ssop+=options,skiprtp
map <buffer> a b
map c d
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
edit a.txt
set ssop+=options,skiprtp
nmap <buffer> <silent> a b
imap <buffer> <expr> c 'd'
iabbrev <buffer> e f
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
edit a.txt
set ssop+=options,skiprtp
map <buffer> a b
split b.txt
map <buffer> c d
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
edit a.txt
set ssop+=localoptions
map <buffer> a b
map c d
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
edit a.txt
set ssop+=localoptions
map <buffer> a b
split b.txt
map <buffer> c d
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
edit a.txt
map <buffer> a b
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
edit a.txt
set ssop+=options,skiprtp
map <buffer> <C-a> <C-b>
map <buffer> <F1> <Nop>
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
edit a.txt
set ssop+=options,skiprtp
map a b
map c d
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
edit a.txt
set ssop+=options,skiprtp
mapclear
mapclear!
map a b
abbreviate c d
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
edit a.txt
set ssop=options
mapclear
mapclear!
map a b
call Ses()
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
edit a.txt
map <buffer> a b
set viewoptions+=options
mkview! v.vim
call Show('v.vim')
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
edit a.txt
map a b
iabbrev c d
mkexrc! e.vim
mapclear
mapclear!
abclear
source e.vim
echo maparg('a', 'n') maparg('c', 'i')
iabbrev
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
edit a.txt
set tabstop=3
mkexrc! e.vim
set tabstop&
source e.vim
echo &ts
"---

function! Rep(s, x) abort
  let i = stridx(a:s, a:x)
  return i < 0 ? a:s : strpart(a:s, 0, i) . 'CWD' . Rep(strpart(a:s, i + len(a:x)), a:x)
endfunction
function! Show(f) abort
  let cwd = getcwd()
  for l in readfile(a:f)
    if l[:3] !=# 'set ' || index(['grepformat', 'grepprg', 'helplang', 'noloadplugins', 'shadafile', 'updatecount', 'runtimepath', 'packpath'], split(l[4:], '=')[0]) < 0
      echo substitute(Rep(l, cwd), '[^ -~]', '?', 'g')
    endif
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
autocmd BufWinEnter * setlocal filetype=
edit a.txt
map <C-a> <C-b>x
map <M-e> y
mkvimrc! v.vim
mapclear
source v.vim
echo maparg('<C-a>', 'n') maparg('<M-e>', 'n')
echo &cpo
