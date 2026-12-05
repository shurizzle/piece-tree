function T(cmd)
  try
    execute a:cmd
  catch
    echo v:exception
  endtry
endfunction
call T('filter')
call T('filter /x/')
call T('filter x')
call T('filter! /x/')
call T('filter /x')
call T('filter /a[/ ls')
call T('filter /x/ echo "y"')
call T('filter /x/ echomsg "y"')
call T('filter /y/ echomsg "y"')
call T('filter! /y/ echomsg "y"')
call T('filter| echo 1')
call T('filter "x" echo 1')
call T('3filter /x/ echo 1')
call T('filt /x/ echo 2')
call T('filter x  echo 3')
call T('filter #x# echo 4')
call T('filter /x/ filter /y/ echomsg "x"')
call T('filter /x/ filter /y/ echomsg "y"')
call T('silent filter /x/ echomsg "x"')
"---
comclear
command Alpha echo
command Beta echo
command Alps echo
filter /Al/ command
filter! /Al/ command
filter /zz/ command
filter /p/ command Al
"---
mapclear
nnoremap aa xx
nnoremap bb yy
nnoremap cc aa
filter /aa/ nmap
filter! /aa/ nmap
filter /yy/ map
filter /zz/ nmap
iabbrev qq rr
iabbrev ss tt
filter /q/ iabbrev
filter /q/ abbrev
"---
file alpha
enew
file beta
enew
file gamma
filter /a$/ ls
filter! /ta/ ls
filter /zz/ buffers
"---
filter /^tabs/ set all
filter /^sw/ set
filter! /./ set
set shiftwidth=3 tabstop=5
filter /tab/ set
"---
highlight clear
highlight Foo ctermfg=1
highlight Foobar ctermfg=2
filter /Foo/ highlight
filter /^Foob/ highlight
"---
call setline(1, ['one', 'two', 'three', 'four'])
filter /th/ %print
filter! /th/ %number
filter /th/ 1,3#
filter /zz/ %list
"---
let g:alpha = 1
let g:beta = 2
let g:alps = 3
filter /al/ let g:
filter /^g:b/ let g:
filter! /al/ let g:
"---
function Fa()
endfunction
function Fb()
endfunction
filter /Fa/ function
filter! /F[ab]/ function
