#!/usr/bin/env python3
"""The corpus `mkrc`: `:mkexrc`, `:mkvimrc` and the "options" of 'sessionoptions' (`makeset` with `OPT_GLOBAL`, `makemap`): the file is
printed (the directory masked; the options that depend on the machine of the oracle are left out of it).

Usage: python3 -I tools/mkrc_cases.py > crates/rim/src/editor/script/cases/mkrc.vim
Then record it: python3 -I tools/vimscript_oracle.py crates/rim/src/editor/script/cases/mkrc.vim
"""

PRE = r"""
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
"""

CASES = [
    # `:mkexrc` and `:mkvimrc`: the file, the names, the errors
    "mkexrc! e.vim\ncall Show('e.vim')",
    "mkvimrc! v.vim\ncall Show('v.vim')",
    "call Mk('mkexrc')\ncall Show('.exrc')\ncall Mk('mkexrc')\ncall Mk('mkexrc!')",
    "call Mk('mkvimrc')\ncall Show('.nvimrc')\ncall Mk('mkvimrc')\ncall Mk('mkvimrc!')",
    "call Mk('mkexrc sub')\ncall Mk('mkvimrc nodir/x.vim')",
    "mkex! e.vim\nmkv! v.vim\necho readfile('e.vim') == readfile('v.vim')[1:]",
    "autocmd SessionWritePost * echo 'written'\nmkexrc! e.vim\nmkvimrc! v.vim",
    "mkexrc! e.vim\necho v:this_session == ''",
    # global options
    "set tabstop=4\nmkexrc! e.vim\ncall Show('e.vim')",
    "set expandtab shiftwidth=2 nowrap\nmkexrc! e.vim\ncall Show('e.vim')",
    "set nonumber norelativenumber\nmkexrc! e.vim\ncall Show('e.vim')",
    "set number relativenumber list\nmkexrc! e.vim\ncall Show('e.vim')",
    "set ignorecase smartcase hlsearch incsearch\nmkexrc! e.vim\ncall Show('e.vim')",
    "set textwidth=70 wrapmargin=3\nmkexrc! e.vim\ncall Show('e.vim')",
    "set scrolloff=5 sidescrolloff=3 sidescroll=1\nmkexrc! e.vim\ncall Show('e.vim')",
    "set listchars=tab:>-,trail:. fillchars=vert:\\|\nmkexrc! e.vim\ncall Show('e.vim')",
    "set shell=/bin/zsh\nmkexrc! e.vim\ncall Show('e.vim')",
    "set tags=./tags,tags,~/tags\nmkexrc! e.vim\ncall Show('e.vim')",
    "set path+=/usr/include\nmkexrc! e.vim\ncall Show('e.vim')",
    "set comments=b:#,fb:\u2022\nmkexrc! e.vim\ncall Show('e.vim')",
    "set tags=\\ a\\\\b\\\"c\nmkexrc! e.vim\ncall Show('e.vim')",
    "set matchpairs+=<:>\nmkexrc! e.vim\ncall Show('e.vim')",
    "set wildchar=<C-E>\nmkexrc! e.vim\ncall Show('e.vim')",
    "set wildcharm=<Tab>\nmkexrc! e.vim\ncall Show('e.vim')",
    "set mouse=a\nmkexrc! e.vim\ncall Show('e.vim')",
    "set filetype=vim\nmkexrc! e.vim\ncall Show('e.vim')",
    "set fileformat=dos endofline\nmkexrc! e.vim\ncall Show('e.vim')",
    "set cindent\nmkexrc! e.vim\ncall Show('e.vim')",
    "set rtp+=/tmp/x\nset ssop+=options\nedit a.txt\ncall Ses()",
    "set rtp+=/tmp/x\nset ssop+=options,skiprtp\nedit a.txt\ncall Ses()",
    "set cmdheight=2 laststatus=3 showtabline=2\nmkexrc! e.vim\ncall Show('e.vim')",
    "set formatoptions-=t formatoptions+=jn\nmkexrc! e.vim\ncall Show('e.vim')",
    "set readonly nomodifiable\nmkexrc! e.vim\ncall Show('e.vim')",
    "set cursorline cursorcolumn colorcolumn=80\nmkexrc! e.vim\ncall Show('e.vim')",
    "set tabstop=4\nedit a.txt\nset ssop+=options,skiprtp\ncall Ses()",
    "set tabstop=4 number\nedit a.txt\nsplit b.txt\nset ssop+=options,skiprtp\ncall Ses()",
    "set ssop+=options,skiprtp\nedit a.txt\nsetlocal tabstop=3 nonumber\ncall Ses()",
    "set ssop+=options,skiprtp\nedit a.txt\nset number\nsplit b.txt\nsetlocal nonumber\ncall Ses()",
    "set ssop+=options,skiprtp\nedit a.txt\nsetlocal number\ncall Ses()",
    "set ssop+=options,skiprtp\nedit a.txt\nset wrap\nsetlocal nowrap\ncall Ses()",
    "set ssop+=options,skiprtp\nedit a.txt\nset nowrap\nsetlocal wrap\ncall Ses()",
    "set ssop+=options,skiprtp\nedit a.txt\nset foldmethod=indent\ncall Ses()",
    "set ssop+=options,skiprtp\nedit a.txt\nsetlocal path=/a/b,c\ncall Ses()",
    "set ssop+=options,skiprtp\nedit a.txt\nset ssop-=options ssop+=localoptions\nset number\ncall Ses()",
    "set ssop+=options,skiprtp\nedit a.txt\nset ssop-=options ssop+=localoptions\nset number\ncall Ses()",
    "set ssop-=options\nedit a.txt\nset tabstop=4\ncall Ses()",
    # mappings and abbreviations of each mode
    "map a b\nmkexrc! e.vim\ncall Show('e.vim')",
    "nmap a b\nxmap c d\nsmap e f\nomap g h\nimap i j\ncmap k l\nlmap m n\ntmap o p\nmkexrc! e.vim\ncall Show('e.vim')",
    "noremap a b\nnnoremap c d\nxnoremap e f\nsnoremap g h\nonoremap i j\ninoremap k l\ncnoremap m n\nlnoremap o p\ntnoremap q r\nmkexrc! e.vim\ncall Show('e.vim')",
    "vmap a b\nvnoremap c d\nmap! e f\nnoremap! g h\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a b\nnunmap a\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a b\nsunmap a\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a b\nxunmap a\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a b\nounmap a\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a b\nvunmap a\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a b\nnunmap a\nsunmap a\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a b\nnunmap a\nounmap a\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a b\nxunmap a\nounmap a\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a b\nxunmap a\nsunmap a\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a b\nsunmap a\nounmap a\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a b\nunmap a\nnmap a n\nomap a o\nmkexrc! e.vim\ncall Show('e.vim')",
    "map! a b\ncunmap a\nmkexrc! e.vim\ncall Show('e.vim')",
    "map! a b\niunmap a\nmkexrc! e.vim\ncall Show('e.vim')",
    "map <buffer> a b\nmap c d\nmkexrc! e.vim\ncall Show('e.vim')",
    "map <nowait> a b\nmap <silent> c d\nmap <expr> e 'f'\nmap <nowait> <silent> <expr> g 'h'\nmkexrc! e.vim\ncall Show('e.vim')",
    "map <unique> a b\nmap <script> c d\nmap <special> <C-e> f\nmkexrc! e.vim\ncall Show('e.vim')",
    "nnoremap <script> a b\nnmap <script> c d\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a <Nop>\nmap b <nop>\nmap c\\ d e\nmkexrc! e.vim\ncall Show('e.vim')",
    "map <Space>a <Space>b\nmap a<Space> b\nmap <Space> b\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a <Space>\nmap b <Space>c\nmap c  <lt>d\nmap d <Bar>e\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a <lt>b>\nmap <lt>x y\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a b|c\nmap d e\\|f\nmkexrc! e.vim\ncall Show('e.vim')",
    "map <F1> :echo<CR>\nmap <S-F2> x\nmap <C-Left> y\nmap <M-a> z\nmap <C-A> q\nmkexrc! e.vim\ncall Show('e.vim')",
    "map <Up> k\nmap <Home> 0\nmap <Del> x\nmap <BS> h\nmap <Tab> i\nmap <Esc> q\nmap <CR> j\nmkexrc! e.vim\ncall Show('e.vim')",
    "map <C-a> <C-b>\nmap <C-@> x\nmap <NL> y\nmap <C-J> z\nmkexrc! e.vim\ncall Show('e.vim')",
    "map <LeftMouse> x\nmap <2-LeftMouse> y\nmap <ScrollWheelUp> z\nmkexrc! e.vim\ncall Show('e.vim')",
    "map <Plug>(x) y\nmap z <Plug>(x)\nmkexrc! e.vim\ncall Show('e.vim')",
    "map <SID>x y\nmap z <SID>x\nmap w <SNR>3_x\nmkexrc! e.vim\ncall Show('e.vim')",
    "map \u00e9 \u00fc\nmap \u2022 \u2022x\nmkexrc! e.vim\ncall Show('e.vim')",
    "map <M-\u00e9> x\nmap a \u20ac\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a b\nmap ab c\nmap abc d\nmap b e\nmkexrc! e.vim\ncall Show('e.vim')",
    "map a b\nmap a c\nmkexrc! e.vim\ncall Show('e.vim')",
    "mapclear\nmkexrc! e.vim\ncall Show('e.vim')",
    "mapclear\nmapclear!\nmkexrc! e.vim\ncall Show('e.vim')",
    "mapclear\nmap a b\nmap <C-a> c\nmap \\x y\nmkexrc! e.vim\ncall Show('e.vim')",
    "mapclear\nmap <expr> a '\"b'\nmap <expr> c getline('.')\nmkexrc! e.vim\ncall Show('e.vim')",
    "mapclear\nmap a :echo 'x y'<CR>\nmap b :s/a/b/<CR>\nmkexrc! e.vim\ncall Show('e.vim')",
    "mapclear\nmap \\\\ x\nmap \"a b\nmap c \\\nmkexrc! e.vim\ncall Show('e.vim')",
    "mapclear\nmapclear!\nabbreviate teh the\nmkexrc! e.vim\ncall Show('e.vim')",
    "mapclear\nmapclear!\niabbrev teh the\ncabbrev xx yy\nnoreabbrev zz ww\nmkexrc! e.vim\ncall Show('e.vim')",
    "mapclear\nmapclear!\niabbrev <buffer> teh the\nabbreviate <expr> now strftime('x')\nmkexrc! e.vim\ncall Show('e.vim')",
    "mapclear\nmapclear!\niabbrev <script> a b\ninoreabbrev <silent> c d\nmkexrc! e.vim\ncall Show('e.vim')",
    "mapclear\nmapclear!\nabbreviate a <Nop>\nabbreviate b \u00e9\nabbreviate c <C-A>x\nmkexrc! e.vim\ncall Show('e.vim')",
    "mapclear\nmapclear!\niabbrev a b\niunabbrev a\nmkexrc! e.vim\ncall Show('e.vim')",
    "mapclear\nmapclear!\nabbreviate a b\ncunabbrev a\nmkexrc! e.vim\ncall Show('e.vim')",
    "mapclear\nmapclear!\nabbreviate a b\nabbreviate c d\nabbreviate e f\nmkexrc! e.vim\ncall Show('e.vim')",
    "mapclear\nmapclear!\nmap a b\nabbreviate c d\nmkvimrc! v.vim\ncall Show('v.vim')",
    # buffer-local mappings and abbreviations in a session and the view
    "edit a.txt\nset ssop+=options,skiprtp\nmap <buffer> a b\nmap c d\ncall Ses()",
    "edit a.txt\nset ssop+=options,skiprtp\nnmap <buffer> <silent> a b\nimap <buffer> <expr> c 'd'\niabbrev <buffer> e f\ncall Ses()",
    "edit a.txt\nset ssop+=options,skiprtp\nmap <buffer> a b\nsplit b.txt\nmap <buffer> c d\ncall Ses()",
    "edit a.txt\nset ssop+=localoptions\nmap <buffer> a b\nmap c d\ncall Ses()",
    "edit a.txt\nset ssop+=localoptions\nmap <buffer> a b\nsplit b.txt\nmap <buffer> c d\ncall Ses()",
    "edit a.txt\nmap <buffer> a b\ncall Ses()",
    "edit a.txt\nset ssop+=options,skiprtp\nmap <buffer> <C-a> <C-b>\nmap <buffer> <F1> <Nop>\ncall Ses()",
    "edit a.txt\nset ssop+=options,skiprtp\nmap a b\nmap c d\ncall Ses()",
    "edit a.txt\nset ssop+=options,skiprtp\nmapclear\nmapclear!\nmap a b\nabbreviate c d\ncall Ses()",
    "edit a.txt\nset ssop=options\nmapclear\nmapclear!\nmap a b\ncall Ses()",
    "edit a.txt\nmap <buffer> a b\nset viewoptions+=options\nmkview! v.vim\ncall Show('v.vim')",
    "edit a.txt\nmap a b\niabbrev c d\nmkexrc! e.vim\nmapclear\nmapclear!\nabclear\nsource e.vim\necho maparg('a', 'n') maparg('c', 'i')\niabbrev",
    "edit a.txt\nset tabstop=3\nmkexrc! e.vim\nset tabstop&\nsource e.vim\necho &ts",
    "edit a.txt\nmap <C-a> <C-b>x\nmap <M-e> y\nmkvimrc! v.vim\nmapclear\nsource v.vim\necho maparg('<C-a>', 'n') maparg('<M-e>', 'n')\necho &cpo",
]


def main():
    out = []
    for c in CASES:
        out.append(PRE + c)
    print('\n"---\n'.join(out))


main()
