#!/usr/bin/env python3
"""The corpus `mksession`: `:mksession` writes a session file for a layout, the file is printed (the directory masked), the editor is
emptied and the file sourced, and the restored state is printed.

Usage: python3 -I tools/mksession_cases.py > crates/rim/src/editor/script/cases/mksession.vim
Then record it: python3 -I tools/vimscript_oracle.py crates/rim/src/editor/script/cases/mksession.vim
"""

PRE = r"""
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
"""

CASES = [
    # layouts
    "edit a.txt",
    "edit a.txt\n5\nsplit b.txt\n8",
    "edit a.txt\nvsplit b.txt\nwincmd l\n3",
    "edit a.txt\nsplit b.txt\nvsplit c.txt\nwincmd j\nvsplit a.txt",
    "edit a.txt\nsplit b.txt\nsplit c.txt\nwincmd k\nwincmd k",
    "edit a.txt\nvsplit b.txt\nsplit c.txt\nwincmd l\nsplit a.txt\nwincmd h",
    "edit a.txt\nsplit\nsplit\nsplit",
    # sizes
    "edit a.txt\nsplit b.txt\nresize 5",
    "edit a.txt\nvsplit b.txt\nvertical resize 20",
    "edit a.txt\nsplit b.txt\nvsplit c.txt\nresize 4\nwincmd l\nvertical resize 10",
    "set ssop-=winsize\nedit a.txt\nsplit b.txt\nresize 5",
    "set ssop+=resize\nedit a.txt\nsplit b.txt\nresize 5",
    "set ssop+=winpos\nedit a.txt\nsplit b.txt",
    "set ssop+=skiprtp\nedit a.txt",
    # tab pages
    "edit a.txt\ntabnew b.txt\ntabnew c.txt\ntabnext 1",
    "edit a.txt\ntabnew b.txt\nsplit c.txt\ntabnew\ntabnext 2",
    "edit a.txt\ntabnew b.txt\ntabnew c.txt",
    "set ssop-=tabpages\nedit a.txt\ntabnew b.txt\nsplit c.txt",
    "set stal=1\nedit a.txt\ntabnew b.txt\nvsplit c.txt\ntabnext 1",
    "edit a.txt\ntabnew\ntabnew b.txt",
    "tabedit a.txt\ntabedit b.txt\n4\ntabnext 1\n6",
    # buffers
    "edit a.txt\nedit b.txt\nedit c.txt",
    "set ssop-=buffers\nedit a.txt\nedit b.txt\nedit c.txt",
    "set hidden\nedit a.txt\nedit b.txt\n9\nedit c.txt\nbuffer 2",
    "edit a.txt\nedit b.txt\nedit #",
    "edit a.txt\nsplit b.txt\nedit c.txt\nwincmd j\nedit #",
    "edit a.txt\nbadd b.txt\nsplit c.txt\nbdelete 1",
    "edit a.txt\nenew\nsplit b.txt",
    "edit a.txt\nenew\nsplit b.txt\nset ssop-=blank",
    "edit a.txt\nsplit\nenew\nsetlocal buftype=nofile\nfile scratchname",
    "edit a.txt\nsplit\nenew\nsetlocal buftype=nofile\nset ssop-=blank",
    "edit a.txt\nsplit\nenew\nsetlocal buftype=nofile\nfile scratchname\nwincmd k",
    "edit a.txt\nset nobuflisted\nsplit b.txt",
    "edit a.txt\nsplit b.txt\nset ssop-=blank\nwincmd j\nenew",
    # arguments
    "args a.txt b.txt c.txt\nnext",
    "args a.txt b.txt c.txt\nnext\nnext\nsplit",
    "args a.txt b.txt c.txt\nsplit\nnext",
    "args a.txt b.txt c.txt\nsplit\narglocal\nargdelete a.txt\nnext",
    "edit a.txt\nsplit b.txt\narglocal c.txt sub/d.txt",
    "edit a.txt\nsplit b.txt\narglocal c.txt sub/d.txt\nlcd sub",
    "set ssop-=curdir\nargs a.txt b.txt\nsplit\narglocal b.txt\nargs! a.txt",
    "args a.txt b.txt\ntabnew\nargs c.txt\ntabnext 1",
    "args a.txt b.txt c.txt\ntabnew\nnext\ntabnext 1",
    "args a.txt b.txt c.txt\nedit b.txt\nsplit",
    "args a.txt b.txt c.txt\nnext\nedit c.txt",
    "args a.txt\nargadd b.txt\nargdelete a.txt",
    # folds
    "edit a.txt\n3,5fold\n10,15fold\n12,13fold",
    "edit a.txt\n3,5fold\n10,15fold\n12,13fold\nnormal! zo",
    "edit a.txt\n3,5fold\n10,15fold\n12,13fold\n11\nnormal! zc",
    "edit a.txt\nsplit\n3,5fold\nwincmd j\n10,11fold",
    "set ssop-=folds\nedit a.txt\n3,5fold",
    "edit a.txt\nset foldmethod=indent foldlevel=1 foldcolumn=2",
    "edit a.txt\nset foldmethod=marker foldmarker=<<,>> nofoldenable",
    # cursor and scrolling
    "edit a.txt\n20\nnormal! zt",
    "edit a.txt\n12\nnormal! zz4l",
    "edit a.txt\nset nowrap\n3\nnormal! 15|",
    "edit a.txt\nnormal! $",
    "edit a.txt\nsplit b.txt\n9\nnormal! 3|\nwincmd j\n14\nnormal! 5|",
    "call writefile([repeat('x', 200), repeat('y', 200)], 'long.txt')\nedit long.txt\nset nowrap\nnormal! 150|\nnormal! zs",
    # local options
    "edit a.txt\nsetlocal nowrap number\nsplit b.txt\nsetlocal list",
    "autocmd BufReadPost * setlocal ft=\nset ssop+=localoptions\nedit a.txt\nsetlocal nowrap number tabstop=4\nsplit b.txt\nsetlocal list",
    "autocmd BufReadPost * setlocal ft=\nset ssop+=localoptions\nedit a.txt\nsetlocal textwidth=20 shiftwidth=2 expandtab foldcolumn=1",
    "autocmd BufReadPost * setlocal ft=\nset ssop+=localoptions\nedit a.txt\nsetlocal filetype=text",
    "autocmd BufReadPost * setlocal ft=\nset ssop+=localoptions\nedit a.txt\nsetlocal scrolloff=3 fillchars=eob:~",
    # directories
    "edit a.txt\ncd sub",
    "edit sub/d.txt\ncd sub",
    "edit a.txt\nsplit sub/d.txt\nlcd sub",
    "edit a.txt\nsplit sub/d.txt\nlcd sub\nwincmd j",
    "edit a.txt\ntabnew sub/d.txt\ntcd sub\ntabnext 1",
    "edit a.txt\ntabnew sub/d.txt\ntcd sub\nsplit\nlcd ..",
    "edit a.txt\nsplit sub/d.txt\nlcd sub\ncd .",
    "set ssop-=curdir\nedit a.txt\ncd sub",
    "set ssop-=curdir\nset ssop+=sesdir\nedit a.txt\nsplit sub/d.txt",
    "set ssop-=curdir\nset ssop+=sesdir\nedit sub/d.txt\ncd sub\nMk('mksession! ../s.vim')",
    "set ssop-=curdir\nset ssop+=sesdir\nedit a.txt\nsplit b.txt\nlcd sub",
    "set ssop-=curdir\nedit a.txt\nsplit sub/d.txt\nlcd sub",
    "set ssop-=curdir\nedit a.txt\ntabnew\ntcd sub",
    "set ssop+=sesdir",
    "set ssop-=curdir ssop+=sesdir\nset ssop?",
    "set ssop=bogus",
    "set ssop=curdir,sesdir",
    "set ssop=buffers,blank\nset ssop?\nset ssop&\nset ssop?",
    "edit a.txt\ncd sub\nlcd ..\nsplit",
    "edit a.txt\ncd sub\nedit d.txt\nedit ../a.txt",
    # globals
    "set ssop+=globals\nlet g:Foo = 'bar'\nlet g:lower = 1\nlet g:ALLUP = 1\nlet g:List = [1]",
    "set ssop+=globals\nlet g:Num = 12",
    "set ssop+=globals\nlet g:Fl = -1.5",
    "set ssop+=globals\nlet g:Fl2 = 2.25",
    "set ssop+=globals\nlet g:Esc = \"a\\\\b\\\"c\\nd\\re\"",
    "let g:Foo = 'bar'",
    "set ssop+=globals\nlet g:Foo = 'bar'\nlet g:MyBool = v:true\nlet g:Dict = {}",
    # events and variables
    "autocmd SessionWritePost * echo 'written' Rep(expand('<afile>'), getcwd())\nedit a.txt\nsplit",
    "autocmd SessionLoadPost * echo 'loaded' exists('SessionLoad') winnr('$')\nedit a.txt\nsplit",
    "autocmd SessionLoadPre * echo 'pre' exists('SessionLoad')\nedit a.txt",
    "edit a.txt\nlet v:this_session = 'before'\nmksession! s.vim\necho Rep(v:this_session, getcwd())",
    "edit a.txt\nmksession! sub/s.vim\necho Rep(v:this_session, getcwd())",
    "edit a.txt\nlet v:this_session = 'before'\ncall Mk('mksession! nodir/s.vim')\necho v:this_session",
    "edit a.txt\nmksession!\necho Rep(v:this_session, getcwd())\necho filereadable('Session.vim')",
    "edit a.txt\ncall Mk('mksession s.vim')\ncall Mk('mksession s.vim')\ncall Mk('mksession! s.vim')\ncall Mk('mksession sub')",
    "edit a.txt\nlet SessionLoad = 5\nmksession! s.vim\necho exists('SessionLoad')",
    "edit a.txt\nautocmd SessionWritePost * echo 'ok'\ncall Mk('mksession nodir/s.vim')",
    "edit a.txt\nsplit\nmks! s.vim\necho filereadable('s.vim')",
    "edit a.txt\nset hlsearch\n/line\nmksession! s.vim",
    "edit a.txt\n/line\nnohlsearch\nmksession! s.vim",
    "edit a.txt\ncall writefile(['echo \"extra\"'], 'sx.vim')\nmksession! s.vim",
    "edit a.txt\nset shortmess=filnxtToOS\nmksession! s.vim\necho &shortmess",
    "edit a.txt\nset winheight=5 winwidth=20\nsplit\nvsplit",
    "edit a.txt\nset winminheight=2\nsplit",
    # modified and special buffers
    "edit a.txt\ncall setline(1, 'changed')\nsplit b.txt",
    "enew\nsplit a.txt",
    "enew\nsplit\nsplit a.txt",
    "edit a.txt\nsplit\nwincmd j\nenew\nfile named",
    "edit a.txt\nnew\nsetlocal buftype=quickfix",
    "edit a.txt\nvnew\nsetlocal buftype=acwrite\nfile acw",
    # floats
    "edit a.txt\nlet b = bufadd('f.zzz')\ncall nvim_open_win(b, v:false, {'relative': 'editor', 'row': 1, 'col': 1, 'width': 10, 'height': 3})\nsplit b.txt",
    # terminal-free sanity: many windows
    "edit a.txt\nsplit b.txt\nvsplit c.txt\nwincmd j\nsplit sub/d.txt\nwincmd l\nsplit a.txt\nwincmd k",
    "edit a.txt\nvsplit\nvsplit\nvsplit\nsplit\nsplit\nwincmd =",
    # window bar and other window options in layout
    "edit a.txt\nsplit b.txt\nset winbar=hello\nwincmd j",
    "edit a.txt\nsplit b.txt\nset laststatus=3",
    "edit a.txt\nsplit b.txt\nset laststatus=0",
    "edit a.txt\nsplit b.txt\nset cmdheight=3",
    "edit a.txt\nsplit b.txt\nset showtabline=2",
    "edit a.txt\nsplit b.txt\nset noequalalways\nresize 3",
    "edit a.txt\nsplit b.txt\nset winfixheight\nwincmd j",
]


def main():
    out = []
    for c in CASES:
        lines = c.split("\n")
        body = [l if not l.startswith("Mk(") else "call " + l for l in lines]
        out.append(PRE + "\n".join(body) + "\ncall Ses()" + ("" if "localoptions" in c else "\ncall Restore()"))
    print('\n"---\n'.join(out))


main()
