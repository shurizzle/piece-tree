silent! set rtp=.
colorscheme
"---
silent! set rtp=.
colorscheme nosuch
"---
silent! set rtp=.
colorscheme   nosuch  
"---
silent! set rtp=.
call mkdir('colors', 'p')
call writefile(['hi clear', 'let g:colors_name = ''s1''', 'hi Foo ctermfg=1', 'hi Normal ctermbg=2'], 'colors/s1.vim')
colorscheme s1
colorscheme
hi Foo
hi Normal
echo g:colors_name
"---
silent! set rtp=.
call mkdir('colors', 'p')
call writefile(['hi clear', 'let g:colors_name = ''s1''', 'hi Foo ctermfg=1'], 'colors/s1.vim')
colorscheme s1
hi clear
echo exists('g:colors_name')
hi Foo
colorscheme
"---
silent! set rtp=.
call mkdir('colors', 'p')
call writefile(['hi clear', 'let g:colors_name = ''s1''', 'if &bg == ''light''', 'hi Foo ctermfg=1', 'else', 'hi Foo ctermfg=2', 'endif'], 'colors/s1.vim')
colorscheme s1
hi Foo
set bg=light
hi Foo
echo g:colors_name
set bg=dark
hi Foo
"---
silent! set rtp=.
call mkdir('colors', 'p')
call writefile(['hi clear', 'let g:colors_name = ''s1''', 'set bg=dark', 'hi Foo ctermfg=5'], 'colors/s1.vim')
colorscheme s1
set bg=light
echo &bg exists('g:colors_name')
hi Foo
hi Search
"---
silent! set rtp=.
call mkdir('colors', 'p')
call writefile(['let g:colors_name = ''s1''', 'hi Foo ctermfg=1', 'echo ''loading s1'''], 'colors/s1.vim')
colorscheme s1
colorscheme s1
set bg=light
set bg=light
"---
silent! set rtp=.
call mkdir('colors', 'p')
call writefile(['let g:colors_name = ''s1''', 'colorscheme s2'], 'colors/s1.vim')
call writefile(['let g:colors_name = ''s2''', 'hi Foo ctermfg=2'], 'colors/s2.vim')
colorscheme s1
echo g:colors_name
hi Foo
"---
silent! set rtp=.
call mkdir('colors', 'p')
call writefile(['echo ''no name''', 'hi Foo ctermfg=3'], 'colors/s1.vim')
colorscheme s1
colorscheme
set bg=light
hi Foo
hi Search
"---
silent! set rtp=.
call mkdir('colors', 'p')
call writefile(['let g:colors_name = ''s1''', 'error here'], 'colors/s1.vim')
colorscheme s1
colorscheme
"---
silent! set rtp=.
let g:colors_name = 'nosuch'
set bg=light
hi Search
echo exists('g:colors_name')
"---
silent! set rtp=.
call mkdir('colors', 'p')
call writefile(['let g:colors_name = ''s1''', 'hi Foo ctermfg=4'], 'colors/s1.vim')
let g:colors_name = 's1'
set bg=light
hi Foo
set bg=dark
hi Foo
"---
silent! set rtp=.
hi Normal ctermbg=15
echo &bg
hi Normal ctermbg=0
echo &bg
"---
silent! set rtp=.
call mkdir('colors', 'p')
call writefile(['hi clear', 'let g:colors_name = ''s1''', 'hi Normal ctermbg=15'], 'colors/s1.vim')
colorscheme s1
echo &bg g:colors_name
"---
silent! set rtp=.
call mkdir('colors', 'p')
call writefile(['hi clear', 'let g:colors_name = ''s1'''], 'colors/s1.vim')
set bg=light
colorscheme s1
set bg=dark
echo exists('g:colors_name')
hi Search
"---
call writefile(['hi default link Foo Bar'], 'a.vim')
source a.vim
hi link Foo Bar
hi default Foo ctermfg=3
hi Foo
"---
call writefile(['hi link Foo Bar'], 'a.vim')
call writefile(['hi link Foo Bar'], 'b.vim')
source a.vim
source b.vim
hi default Foo ctermfg=3
hi Foo
"---
call writefile(['hi link Foo Bar'], 'a.vim')
source a.vim
source a.vim
hi default Foo ctermfg=3
hi Foo
"---
call writefile(['hi link Foo Bar'], 'a.vim')
source a.vim
hi link Foo Bar
hi default Foo ctermfg=3
hi Foo
"---
call writefile(['hi default link Foo Bar'], 'a.vim')
source a.vim
hi default link Foo Bar
hi default Foo ctermfg=3
hi Foo
"---
call writefile(['hi default link Foo Bar'], 'a.vim')
call writefile(['hi link Foo Bar'], 'b.vim')
source a.vim
source b.vim
hi clear Foo
hi Foo
hi default Foo ctermfg=2
hi Foo
"---
call writefile(['hi Foo ctermfg=1'], 'a.vim')
source a.vim
hi link Foo Bar
hi Foo
"---
call writefile(['hi link Foo Bar'], 'a.vim')
source a.vim
hi clear Foo
hi link Foo Bar
hi default Foo ctermfg=3
hi Foo
"---
hi link Foo Bar
hi default Foo ctermfg=3
hi Foo
"---
hi link Foo Bar
hi link Foo Bar
hi default Foo ctermfg=3
hi Foo
"---
call writefile(['hi Foo ctermfg=1', '', 'hi Bar ctermfg=2'], 'a.vim')
source a.vim
verbose hi Foo
verbose hi Bar
hi Foo
"---
call writefile(['hi Foo ctermfg=1'], 'a.vim')
source a.vim
set verbose=1
hi Foo
set verbose=0
hi Foo
echo &verbose
"---
call writefile(['hi Foo ctermfg=1'], 'a.vim')
source a.vim
1verbose hi Foo
0verbose hi Foo
9verbose hi Foo
3verbose echo &verbose
echo &verbose
"---
call writefile(['hi link Foo Bar'], 'a.vim')
source a.vim
verbose hi Foo
"---
call writefile(['hi default link Foo Bar', 'hi clear Foo'], 'a.vim')
source a.vim
verbose hi Foo
"---
call writefile(['hi default link Foo Bar'], 'a.vim')
call writefile(['hi Foo ctermfg=3'], 'b.vim')
source a.vim
source b.vim
hi clear Foo
verbose hi Foo
"---
call writefile(['function! F()', '  hi Foo ctermfg=1', 'endfunction', 'call F()'], 'a.vim')
source a.vim
verbose hi Foo
"---
call writefile(['function! F()', '  echo 1', '  hi Foo ctermfg=1', 'endfunction'], 'a.vim')
source a.vim
call F()
verbose hi Foo
"---
hi Foo ctermfg=1
verbose hi Foo
"---
call writefile(['hi Foo ctermfg=1'], 'a.vim')
source a.vim
verbose hi Search
verbose hi Foo Bar
"---
call writefile(['hi Foo ctermfg=1'], 'a.vim')
source a.vim
source a.vim
verbose hi Foo
"---
call writefile(['hi Foo ctermfg=1'], 'a.vim')
call writefile(['hi Foo ctermfg=2'], 'b.vim')
source a.vim
source b.vim
verbose hi Foo
"---
call writefile(['hi Foo ctermfg=1'], 'a.vim')
source a.vim
verbose verbose hi Foo
"---
call writefile(['silent hi Foo ctermfg=1', 'hi Zed ctermfg=2'], 'a.vim')
source a.vim
verbose hi Foo
verbose hi Zed
"---
call writefile(['execute ''hi Foo ctermfg=1'''], 'a.vim')
source a.vim
verbose hi Foo
"---
call writefile(['hi Foo ctermfg=1 | hi Bar ctermfg=2'], 'a.vim')
source a.vim
verbose hi Foo
verbose hi Bar
"---
set verbose?
set vbs=3
set verbose?
set verbose=-1
"---
set verbose=x
"---
call writefile(['set sw=2', 'set nonu', 'set et'], 'a.vim')
source a.vim
verbose set sw? nu? et?
verbose set sw nu et
set sw?
"---
call writefile(['set sw=2'], 'a.vim')
source a.vim
verbose set ts?
verbose set sw=3
verbose set sw?
"---
call writefile(['setlocal sw=2', 'setlocal ts=3'], 'a.vim')
source a.vim
verbose setlocal sw? ts?
verbose set sw?
"---
call writefile(['function F()', '  set sw=4', 'endfunction'], 'a.vim')
source a.vim
call F()
verbose set sw?
"---
call writefile(['set sw=2'], 'a.vim')
source a.vim
set sw=2
verbose set sw?
"---
call writefile(['set sw=2'], 'a.vim')
source a.vim
verbose set sw?
verbose set sw+=1
verbose set sw?
"---
call writefile(['set bg=light'], 'a.vim')
source a.vim
verbose set bg?
verbose set bg
"---
call writefile(['let &sw = 3'], 'a.vim')
source a.vim
verbose set sw?
"---
call writefile(['set sw=2 ts=3'], 'a.vim')
source a.vim
verbose set sw? ts?
"---
call writefile(['set sw=2 ts=3', 'set sw=5'], 'a.vim')
source a.vim
verbose set sw? ts?
