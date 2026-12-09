echo ctxsize()
call ctxpush()
echo ctxsize()
call ctxpush([])
echo ctxsize()
call ctxpop()
call ctxpop()
echo ctxsize()
"---
call ctxpush([])
echo sort(items(ctxget()))
echo sort(items(ctxget(0)))
"---
try
  call ctxget(5)
catch
  echo v:exception
endtry
echo ctxsize()
"---
try
  call ctxget(-1)
catch
  echo v:exception
endtry
echo ctxsize()
"---
try
  call ctxget('x')
catch
  echo v:exception
endtry
echo ctxsize()
"---
try
  call ctxget(v:true)
catch
  echo v:exception
endtry
echo ctxsize()
"---
try
  call ctxget(1.0)
catch
  echo v:exception
endtry
echo ctxsize()
"---
try
  call ctxpush('x')
catch
  echo v:exception
endtry
echo ctxsize()
"---
try
  call ctxpush({})
catch
  echo v:exception
endtry
echo ctxsize()
"---
try
  call ctxset(1)
catch
  echo v:exception
endtry
echo ctxsize()
"---
try
  call ctxset([])
catch
  echo v:exception
endtry
echo ctxsize()
"---
try
  call ctxset({}, 'x')
catch
  echo v:exception
endtry
echo ctxsize()
"---
try
  call ctxset({}, 9)
catch
  echo v:exception
endtry
echo ctxsize()
"---
try
  call ctxset({})
catch
  echo v:exception
endtry
echo ctxsize()
"---
try
  call ctxpop()
catch
  echo v:exception
endtry
echo ctxsize()
"---
try
  call ctxpush([], 1)
catch
  echo v:exception
endtry
echo ctxsize()
"---
try
  call ctxset({}, 0, 1)
catch
  echo v:exception
endtry
echo ctxsize()
"---
call ctxpush([])
call ctxpush([])
try
  call ctxget(2)
catch
  echo v:exception
endtry
echo ctxget(1) == ctxget(0)
"---
call ctxpop()
echo 'after'
"---
call ctxpush([])
try
  call ctxset({'regs': [1]})
catch
  echo v:exception
endtry
echo sort(items(ctxget()))
"---
call ctxpush([])
try
  call ctxset({'gvars': ['a', 2]})
catch
  echo v:exception
endtry
echo sort(items(ctxget()))
"---
call ctxpush([])
call ctxset({'regs': [], 'funcs': ['echo 1'], 'other': [1], 'jumps': 3, 'bufs': ''})
echo sort(items(ctxget()))
call ctxpop()
echo ctxsize()
"---
call ctxpush([])
call ctxset({'funcs': ['echo 1', 2, [3]]})
echo ctxget().funcs
"---
call ctxpush([])
call ctxpush([])
call ctxset({'funcs': ['echo "one"']}, 1)
echo ctxget(1).funcs ctxget(0).funcs
call ctxpop()
call ctxpop()
"---
call ctxpush([])
call ctxset({'funcs': ['let g:x = 5', 'echo g:x']})
call ctxpop()
echo g:x
"---
call ctxpush(['regs'])
call ctxset({'funcs': ['echo 1']})
echo sort(items(ctxget()))
"---
" x
call ctxpush([])
call ctxset({'regs': ["x"]})
call ctxpop()
echo 'done' ctxsize()
"---
" x
call ctxpush([])
call ctxset({'gvars': ["x"]})
call ctxpop()
echo 'done' ctxsize()
"---
" missing
call ctxpush([])
call ctxset({'regs': ["\n\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" missing
call ctxpush([])
call ctxset({'gvars': ["\n\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" short
call ctxpush([])
call ctxset({'regs': ["\x05\n\x05\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" short
call ctxpush([])
call ctxset({'gvars': ["\x05\n\x05\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" notdict
call ctxpush([])
call ctxset({'regs': ["\x05\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" notdict
call ctxpush([])
call ctxset({'gvars': ["\x05\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" var
call ctxpush([])
call ctxset({'regs': ["\x06\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" var
call ctxpush([])
call ctxset({'gvars': ["\x06\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" buflist
call ctxpush([])
call ctxset({'regs': ["\x09\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" buflist
call ctxpush([])
call ctxset({'gvars': ["\x09\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" hist
call ctxpush([])
call ctxset({'regs': ["\x04\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
set history=0
call ctxpush([])
call ctxset({'gvars': ["\x04\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" sub
call ctxpush([])
call ctxset({'regs': ["\x03\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" sub
call ctxpush([])
call ctxset({'gvars': ["\x03\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" search
call ctxpush([])
call ctxset({'regs': ["\x02\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" search
call ctxpush([])
call ctxset({'gvars': ["\x02\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" gmark
call ctxpush([])
call ctxset({'regs': ["\x07\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" gmark
call ctxpush([])
call ctxset({'gvars': ["\x07\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" jump
call ctxpush([])
call ctxset({'regs': ["\x08\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" jump
call ctxpush([])
call ctxset({'gvars': ["\x08\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" lmark
call ctxpush([])
call ctxset({'regs': ["\x0a\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" lmark
call ctxpush([])
call ctxset({'gvars': ["\x0a\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" change
call ctxpush([])
call ctxset({'regs': ["\x0b\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" change
call ctxpush([])
call ctxset({'gvars': ["\x0b\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" header
call ctxpush([])
call ctxset({'regs': ["\x01\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" header
call ctxpush([])
call ctxset({'gvars': ["\x01\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" unknown
call ctxpush([])
call ctxset({'regs': ["\x0c\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" unknown
call ctxpush([])
call ctxset({'gvars': ["\x0c\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" unknown2
call ctxpush([])
call ctxset({'regs': ["\x0c\n\x02\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" unknown2
call ctxpush([])
call ctxset({'gvars': ["\x0c\n\x02\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" unknown3
call ctxpush([])
call ctxset({'regs': ["\x05\n\x01\x01\x0c\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" unknown3
call ctxpush([])
call ctxset({'gvars': ["\x05\n\x01\x01\x0c\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" unknownshort
call ctxpush([])
call ctxset({'regs': ["\x0c\n\x03\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" unknownshort
call ctxpush([])
call ctxset({'gvars': ["\x0c\n\x03\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" skipshort
call ctxpush([])
call ctxset({'regs': ["\x0b\n\x03\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" skipshort
call ctxpush([])
call ctxset({'gvars': ["\x0b\n\x03\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" two
call ctxpush([])
call ctxset({'regs': ["\x05\n\x01\x01\x05\n\x01\x02"]})
call ctxpop()
echo 'done' ctxsize()
"---
" two
call ctxpush([])
call ctxset({'gvars': ["\x05\n\x01\x01\x05\n\x01\x02"]})
call ctxpop()
echo 'done' ctxsize()
"---
" noint
call ctxpush([])
call ctxset({'regs': ["\x05"]})
call ctxpop()
echo 'done' ctxsize()
"---
" noint
call ctxpush([])
call ctxset({'gvars': ["\x05"]})
call ctxpop()
echo 'done' ctxsize()
"---
" nolen
call ctxpush([])
call ctxset({'regs': ["\x05\n"]})
call ctxpop()
echo 'done' ctxsize()
"---
" nolen
call ctxpush([])
call ctxset({'gvars': ["\x05\n"]})
call ctxpop()
echo 'done' ctxsize()
"---
" empty
call ctxpush([])
call ctxset({'regs': [""]})
call ctxpop()
echo 'done' ctxsize()
"---
" empty
call ctxpush([])
call ctxset({'gvars': [""]})
call ctxpop()
echo 'done' ctxsize()
"---
" nl
call ctxpush([])
call ctxset({'regs': ["", ""]})
call ctxpop()
echo 'done' ctxsize()
"---
" nl
call ctxpush([])
call ctxset({'gvars': ["", ""]})
call ctxpop()
echo 'done' ctxsize()
"---
" nlfirst
call ctxpush([])
call ctxset({'regs': ["", "\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
" nlfirst
call ctxpush([])
call ctxset({'gvars': ["", "\n\x01\x01"]})
call ctxpop()
echo 'done' ctxsize()
"---
let l = v:oldfiles
call ctxpush([])
call ctxpop()
echo l is v:oldfiles
"---
let l = v:oldfiles
call ctxpush([])
call ctxset({'regs': ['\x01\n\x01\x01']})
call ctxpop()
echo l is v:oldfiles v:oldfiles
"---
call setreg('a', 'hello')
call setreg('b', ['x', 'yy'], 'b3')
call setreg('c', ['l1', 'l2'], 'l')
call setreg('-', 'small')
call setreg('0', 'zero')
call setreg('d', ['bl'], 'b')
call ctxpush(['regs'])
call setreg('a', 'changed')
call setreg('b', 'x')
call setreg('c', 'y')
call setreg('-', 'z')
call setreg('0', 'w')
call setreg('e', 'new')
call setreg('d', 'no')
call ctxpop()
for r in ['a', 'b', 'c', '-', '0', 'd', 'e'] | echo r getreg(r, 1, 1) getregtype(r) | endfor
echo sort(items(getreginfo('"')))
"---
call setline(1, ['one two', 'three'])
normal! "ayiw
normal! j"byy
call ctxpush(['regs'])
normal! gg"cyy
echo getreginfo('"').points_to
call ctxpop()
echo getreginfo('"').points_to getreg('c')
"---
call setline(1, ['one two', 'three'])
normal! yiw
call ctxpush(['regs'])
normal! j"dyy
call ctxpop()
echo sort(items(getreginfo('"')))
"---
call setreg('a', '')
call setreg('b', [''], 'l')
call ctxpush(['regs'])
call setreg('a', 'x')
call setreg('b', 'y')
call ctxpop()
echo getreg('a', 1, 1) getreg('b', 1, 1) getregtype('b')
"---
call setreg('+', 'plus')
call setreg('/', 'pat')
call ctxpush(['regs'])
call setreg('/', 'other')
call ctxpop()
echo getreg('/')
"---
call setreg('a', "with\nnl", 'c')
call setreg('b', ['ab', 'c'], 'b')
call ctxpush()
call setreg('a', '')
call setreg('b', '')
call ctxpop()
echo getreg('a', 1, 1) getregtype('a') getregtype('b')
"---
let g:n = 1
let g:s = 'str'
let g:l = [1, 'a', {'k': v:true}]
let g:d = {'x': [1.5]}
let g:b = 0z0102
let g:e = 0z
let g:z = v:null
let g:f = 2.5
let g:t = v:false
call ctxpush(['gvars'])
unlet g:n g:s g:l g:d g:b g:e g:z g:f g:t
let g:extra = 1
call ctxpop()
for k in ['n', 's', 'l', 'd', 'b', 'e', 'z', 'f', 't', 'extra'] | echo k string(get(g:, k, 'missing')) type(get(g:, k)) | endfor
"---
let g:A = function('tr')
let g:B = 1
call ctxpush(['gvars'])
unlet g:A
let g:B = 2
call ctxpop()
echo exists('g:A') g:B
"---
let g:d = {'f': function('tr')}
let g:x = 3
call ctxpush(['gvars'])
let g:x = 4
unlet g:d
call ctxpop()
echo exists('g:d') g:x
"---
let g:l = [function('tr')]
call ctxpush(['gvars'])
unlet g:l
call ctxpop()
echo exists('g:l')
"---
let g:s = "a\nb"
let g:bl = 0z00ff0a
call ctxpush(['gvars'])
unlet g:s g:bl
call ctxpop()
echo string(g:s) string(g:bl)
"---
let g:x = 1
lockvar g:x
call ctxpush(['gvars'])
call ctxpop()
echo g:x
"---
let g:x = 1
call ctxpush(['gvars'])
let g:x = 2
lockvar g:x
call ctxpop()
echo g:x
"---
function F()
  let x = 5
  call ctxpop()
  return x
endfunction
let g:x = 1
call ctxpush(['gvars'])
let g:x = 2
echo F() g:x
"---
let g:dd = {'a': {'b': [1, [2, {}]]}}
call ctxpush(['gvars'])
let g:dd = 0
call ctxpop()
echo g:dd
"---
let g:big = 9223372036854775807
let g:neg = -129
let g:small = -5
call ctxpush(['gvars'])
unlet g:big g:neg g:small
call ctxpop()
echo g:big g:neg g:small
"---
function Foo(a, ...) abort
  echo a:a
  return 1
endfunction
function s:Bar() range dict
endfunction
let F = {-> 1}
let d = {}
function d.f()
endfunction
call ctxpush(['funcs'])
echo sort(ctxget().funcs)
call ctxpush(['sfuncs'])
echo ctxget().funcs
call ctxpush(['funcs', 'sfuncs'])
echo len(ctxget().funcs)
"---
function Foo()
  return 'foo'
endfunction
call ctxpush(['funcs'])
delfunction Foo
echo exists('*Foo')
call ctxpop()
echo exists('*Foo') Foo()
"---
function Foo()
  return 'foo'
endfunction
call ctxpush(['funcs'])
function! Foo()
  return 'bar'
endfunction
call ctxpop()
echo Foo()
"---
function s:Bar()
  return 'bar'
endfunction
function Baz()
endfunction
call ctxpush(['sfuncs'])
delfunction s:Bar
delfunction Baz
call ctxpop()
echo exists('*s:Bar') exists('*Baz')
"---
function Foo()
  return 1
endfunction
call ctxpush(['funcs'])
function! Foo()
  return 2
endfunction
call ctxpush(['funcs'])
echo ctxget(0).funcs ctxget(1).funcs
"---
func J()
  let [l, i] = getjumplist()
  return [map(l, {_, v -> [fnamemodify(bufname(v.bufnr), ':t'), v.lnum, v.col]}), i]
endfunc
echo &shada
call setline(1, range(1, 20))
normal! 5G
normal! 10G
call ctxpush(['jumps', 'bufs'])
echo len(ctxget().jumps) len(ctxget().bufs) J()
"---
func J()
  let [l, i] = getjumplist()
  return [map(l, {_, v -> [fnamemodify(bufname(v.bufnr), ':t'), v.lnum, v.col]}), i]
endfunc
set shada=!,'100
write Xj
call setline(1, range(1, 20))
normal! 5G
normal! 10G
normal! 15G
call ctxpush(['jumps'])
echo J()
clearjumps
normal! 2G
call ctxpop()
echo J()
"---
func J()
  let [l, i] = getjumplist()
  return [map(l, {_, v -> [fnamemodify(bufname(v.bufnr), ':t'), v.lnum, v.col]}), i]
endfunc
set shada=!,'100
write Xj
call setline(1, range(1, 20))
normal! 5G
normal! 10G
call ctxpush(['jumps'])
call ctxpop()
echo J()
"---
func J()
  let [l, i] = getjumplist()
  return [map(l, {_, v -> [fnamemodify(bufname(v.bufnr), ':t'), v.lnum, v.col]}), i]
endfunc
set shada=!,'100
call setline(1, range(1, 20))
normal! 5G
call ctxpush(['jumps'])
echo J()
clearjumps
call ctxpop()
echo J()
"---
set shada=!,'100
write Xj
call setline(1, range(1, 20))
normal! 5G
normal! 3|
normal! 10G
call ctxpush(['jumps'])
enew
silent write Xk
normal! ggx
call ctxpop()
echo map(getjumplist()[0], {_, v -> [fnamemodify(bufname(v.bufnr), ':t'), v.lnum, v.col]}) getjumplist()[1]
"---
func J()
  let [l, i] = getjumplist()
  return [map(l, {_, v -> [fnamemodify(bufname(v.bufnr), ':t'), v.lnum, v.col]}), i]
endfunc
set shada=!,'100,rX
write Xj
call setline(1, range(1, 20))
normal! 5G
call ctxpush(['jumps'])
clearjumps
call ctxpop()
echo J()
"---
func J()
  let [l, i] = getjumplist()
  return [map(l, {_, v -> [fnamemodify(bufname(v.bufnr), ':t'), v.lnum, v.col]}), i]
endfunc
set shada=!,'100,rx
write Xj
call setline(1, range(1, 20))
normal! 5G
call ctxpush(['jumps'])
clearjumps
call ctxpop()
echo J()
"---
set shada=!,'100
badd Xa
badd Xb
call ctxpush(['bufs'])
bwipe Xa Xb
echo map(getbufinfo({'buflisted': 1}), {_, v -> fnamemodify(v.name, ':t')})
call ctxpop()
echo map(getbufinfo({'buflisted': 1}), {_, v -> [fnamemodify(v.name, ':t'), v.lnum]})
"---
set shada=!,'100,%1
badd Xa
badd Xb
call ctxpush(['bufs'])
bwipe Xa Xb
call ctxpop()
echo map(getbufinfo({'buflisted': 1}), {_, v -> fnamemodify(v.name, ':t')})
"---
set shada=!,'100,%0
badd Xa
call ctxpush(['bufs'])
bwipe Xa
call ctxpop()
echo map(getbufinfo({'buflisted': 1}), {_, v -> fnamemodify(v.name, ':t')})
"---
set shada=!,'100
call writefile(range(1, 9), 'Xc')
edit Xc
normal! 6G2|
edit Xd
call ctxpush(['bufs'])
bwipe Xc
call ctxpop()
echo map(getbufinfo({'buflisted': 1}), {_, v -> [fnamemodify(v.name, ':t'), v.lnum]})
buffer Xc
echo line('.') col('.') line("'\"")
"---
set shada=!,'100
badd Xa
call ctxpush(['bufs'])
bwipe Xa
args Xz
call ctxpop()
echo map(getbufinfo({'buflisted': 1}), {_, v -> fnamemodify(v.name, ':t')})
"---
set shada=!,'100
badd Xa
badd Xb
bdelete Xa
call ctxpush(['bufs'])
bwipe Xa Xb
call ctxpop()
echo map(getbufinfo(), {_, v -> [fnamemodify(v.name, ':t'), v.listed]})
"---
set shada=!,'100
badd Xa
call ctxpush(['bufs'])
call ctxpop()
echo map(getbufinfo(), {_, v -> [fnamemodify(v.name, ':t'), v.listed, v.lnum]})
"---
call writefile(range(1, 9), 'Xc')
badd +5 Xc
buffer Xc
echo line('.')
"---
set shada=!,'100
call writefile(range(1, 9), 'Xc')
badd Xc
call ctxpush(['bufs'])
bwipe Xc
call ctxpop()
buffer Xc
echo line('.') line("'\"")
"---
set shada=!,'100
badd Xa
call ctxpush(['bufs'])
bwipe Xa
au BufAdd * echo 'add' fnamemodify(expand('<afile>'), ':t')
au BufNew * echo 'new' fnamemodify(expand('<afile>'), ':t')
call ctxpop()
"---
echo &shada
set shada&
echo &sd
"---
try
  set shada=
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada=!,'100
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada=x
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada='
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada='5,:
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada=:5
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada='5x
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada='5,%
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada=%,'3
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada='3,n/tmp/x
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada='3,rabc,r
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada='3,h,c,!
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada='3,f
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada='3,<
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada="5,'1
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada='3,s5,@2,/1
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada=!
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada='3,,'4
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada=h,'2
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada='3\ 
catch
  echo v:exception
endtry
echo &shada
"---
try
  set shada='3,\ s1
catch
  echo v:exception
endtry
echo &shada
"---
try
  set vi='5
catch
  echo v:exception
endtry
echo &shada
"---
try
  set viminfo='6
catch
  echo v:exception
endtry
echo &shada
"---
set shada+=!
echo &shada
set shada-=h
echo &shada
"---
sandbox set shada='4
"---
echo &directory =~# 'swap//$'
set dir=x,y
echo &dir
set directory&
echo &directory =~# 'swap//$'
"---
call mkdir('d')
call mkdir('e')
for f in ['d/a.swp', 'd/.b.swo', 'd/.swp', 'd/c.txt', 'd/x.swz', 'e/q.swp', 'f.swp', '.g.swx'] | call writefile([], f) | endfor
set directory=d
echo swapfilelist()
set directory=d/
echo swapfilelist()
set directory=d//,e,.
echo swapfilelist()
exe 'set directory=' . getcwd() . '/d//'
echo map(swapfilelist(), {_, v -> substitute(v, getcwd(), 'CWD', 'g')})
set directory=nosuch,
echo swapfilelist()
set directory=
echo swapfilelist()
try
  call swapfilelist(1)
catch
  echo v:exception
endtry
"---
call mkdir('d')
call writefile([], 'd/a b.swp')
call writefile([], 'd/b.sw')
call writefile([], 'd/c.swpp')
call mkdir('d/dir.swp')
set directory=d
echo swapfilelist()
"---
sandbox set directory=x
