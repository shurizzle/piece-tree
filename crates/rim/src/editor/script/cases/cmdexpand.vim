for t in ['messages', 'history', 'mapclear', 'filetypecmd', 'retab', 'syntime', 'breakpoint', 'sign']
  for p in ['', 'c', 'C', 'a*', '?', 'x', 's\l', '-']
    echo t p getcompletion(p, t)
  endfor
endfor
"---
augroup Foo
augroup END
augroup bar
augroup END
echo getcompletion('', 'augroup')
echo getcompletion('f', 'augroup')
echo getcompletion('B', 'augroup')
echo getcompletion('nvim.c*', 'augroup')
augroup! bar
echo getcompletion('', 'augroup')
"---
echo getcompletion('Buf', 'event')
echo getcompletion('bufw', 'event')
echo getcompletion('*Pre', 'event')[:5]
echo len(getcompletion('', 'event'))
augroup Foo
augroup END
echo getcompletion('F', 'event')
"---
command! Hello echo 1
command! Help2 echo 1
command! -buffer Hello echo 2
echo getcompletion('Hel', 'command')
echo getcompletion('ech', 'command')
echo getcompletion('H*2', 'command')
echo getcompletion('e', 'command')[:6]
echo getcompletion('sb', 'command')
"---
let g:myvar = 1
let g:my_other = 2
let b:mybuf = 3
let w:mywin = 4
let t:mytab = 5
echo getcompletion('my', 'var')
echo getcompletion('g:my', 'var')
echo getcompletion('b:', 'var')
echo getcompletion('w:my', 'var')
echo getcompletion('t:', 'var')
echo getcompletion('v:vers', 'var')
echo getcompletion('v:count', 'var')
"---
function! MyFunc()
endfunction
function! MyArgs(a)
endfunction
function! MyVar(...)
endfunction
function! s:Local()
endfunction
let d = {}
function! d.Meth()
endfunction
echo getcompletion('My', 'function')
echo getcompletion('g:My', 'function')
echo getcompletion('My', 'expression')
echo getcompletion('abs', 'function')
echo getcompletion('argid', 'expression')
"---
args a.txt b.txt c.x
echo getcompletion('', 'arglist')
echo getcompletion('b', 'arglist')
echo getcompletion('*.x', 'arglist')
"---
echo getcompletion('', 'nosuch')
echo getcompletion('', 'custom')
echo getcompletion('', 'customlist')
echo getcompletion('', 'custom,')
echo getcompletion(1, 'event')
echo getcompletion('', 1)
"---
function! Cust(a, l, p)
  return "alpha\nbeta\nAlpine\n\nab\\c\n"
endfunction
function! CustL(a, l, p)
  return ['zeta', 1, 'alpha', a:a, a:l, string(a:p)]
endfunction
echo getcompletion('', 'custom,Cust')
echo getcompletion('al', 'custom,Cust')
echo getcompletion('ab\c', 'custom,Cust')
echo getcompletion('x', 'customlist,CustL')
echo getcompletion('', 'custom,Nosuch')
"---
set ignorecase
echo getcompletion('Hist', 'history')
echo getcompletion('Ex', 'command')
set smartcase
echo getcompletion('Ex', 'command')
echo getcompletion('ex', 'command')[:4]
"---
set wildoptions=fuzzy
echo getcompletion('sch', 'syntime')
echo getcompletion('rpt', 'syntime')
echo getcompletion('ae', 'augroup')
