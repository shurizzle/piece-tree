set shada='10,<50,s10,!,%,f1
file Xa
call setline(1, ['one', 'two', 'three'])
let g:FOO = 'bar'
let g:BLOB = 0z0102
let g:low = 1
call setreg('a', 'hello', 'c')
call setreg('b', "one\ntwo\n", 'l')
call setreg('c', ['ab', 'cd'], 'b')
call histadd(':', 'echo 1')
call histadd('/', 'foo')
call histadd('=', '1+1')
call histadd('@', 'ins')
call histadd('>', 'dbg')
call setpos("'a", [1, 1])
call setpos("'b", [2, 2])
call setpos("'A", [2, 1])
silent s/two/TWO/
let @/ = 'pat'
wshada! f.shada
function! Dump(file)
  let l = msgpackparse(readblob(a:file))
  let out = []
  let i = 0
  while i + 3 < len(l)
    let t = l[i]
    let body = l[i+3]
    if t == 1
      call add(out, 'h:' . body.max_kbyte . ':' . body.encoding)
    elseif t == 2
      call add(out, 'sp:' . body.sp . ':' . get(body,'sm','-') . ':' . get(body,'sc','-') . ':' . get(body,'sl','-') . ':' . get(body,'se','-') . ':' . get(body,'su','-') . ':' . get(body,'ss','-') . ':' . get(body,'sh','-') . ':' . get(body,'sb','-') . ':' . get(body,'so','-'))
    elseif t == 3
      call add(out, 'sub:' . body[0])
    elseif t == 4
      call add(out, 'hist:' . string(body))
    elseif t == 5
      call add(out, 'reg:' . body.n . ':' . get(body,'rt',0) . ':' . get(body,'rw',0) . ':' . get(body,'ru',0) . ':' . string(body.rc))
    elseif t == 6
      call add(out, 'var:' . string(body))
    elseif t == 7 || t == 10 || t == 11
      call add(out, (t == 7 ? 'gmark:' : t == 10 ? 'lmark:' : 'change:') . get(body,'n',-1) . ':' . get(body,'l',1) . ':' . get(body,'c',0) . ':' . fnamemodify(body.f, ':t'))
    elseif t == 8
      call add(out, 'jump:' . get(body,'l',1) . ':' . get(body,'c',0) . ':' . fnamemodify(body.f, ':t'))
    elseif t == 9
      let s = []
      for e in body
        call add(s, get(e,'l',1) . ':' . get(e,'c',0) . ':' . fnamemodify(e.f, ':t'))
      endfor
      call add(out, 'bufs:' . string(s))
    else
      call add(out, 'unknown:' . string(t) . ':' . string(body))
    endif
    let i += 4
  endwhile
  return out
endfunction
echo Dump('f.shada')
"---
set shada='10,<50,s10,!,%,f1
file Xa
call setline(1, ['a', 'b', 'c'])
let g:FOO = 'one'
call setreg('a', 'first', 'c')
call histadd(':', 'echo one')
call setpos("'a", [2, 1])
let @/ = 'pat'
wshada! f.shada
let g:FOO = 'two'
let g:BAR = 'new'
call setreg('a', 'second', 'c')
call histadd(':', 'echo two')
call setline(3, ['C'])
wshada f.shada
function! Dump(file)
  let l = msgpackparse(readblob(a:file))
  let out = []
  let i = 0
  while i + 3 < len(l)
    let t = l[i]
    let body = l[i+3]
    if t == 1
      call add(out, 'h')
    elseif t == 2
      call add(out, 'sp:' . body.sp . ':' . get(body,'su','-') . ':' . get(body,'ss','-') . ':' . get(body,'sh','-'))
    elseif t == 3
      call add(out, 'sub:' . body[0])
    elseif t == 4
      call add(out, 'hist:' . string(body))
    elseif t == 5
      call add(out, 'reg:' . body.n . ':' . string(body.rc))
    elseif t == 6
      call add(out, 'var:' . string(body))
    elseif t == 7 || t == 10 || t == 11
      call add(out, (t == 7 ? 'gmark:' : t == 10 ? 'lmark:' : 'change:') . get(body,'n',-1) . ':' . get(body,'l',1) . ':' . get(body,'c',0) . ':' . fnamemodify(body.f, ':t'))
    elseif t == 8
      call add(out, 'jump:' . get(body,'l',1) . ':' . get(body,'c',0) . ':' . fnamemodify(body.f, ':t'))
    elseif t == 9
      let s = []
      for e in body
        call add(s, get(e,'l',1) . ':' . get(e,'c',0) . ':' . fnamemodify(e.f, ':t'))
      endfor
      call add(out, 'bufs:' . string(s))
    endif
    let i += 4
  endwhile
  return out
endfunction
echo Dump('f.shada')
"---
set shada='10,<50,s10,!,%,f1
file Xa
call setline(1, ['a', 'b', 'c'])
let g:FOO = 'one'
let g:BLOB = 0z01ff
call setreg('a', 'first', 'c')
call setreg('b', "l1\nl2\n", 'l')
call setreg('c', ['xy', 'z'], 'b')
call histadd(':', 'echo one')
call histadd('/', 'foo')
call histadd('=', '1+1')
call histadd('@', 'ins')
call histadd('>', 'dbg')
call setpos("'a", [2, 1])
silent s/b/B/
let @/ = 'pat'
wshada! f.shada
let g:FOO = 'changed'
call setreg('a', 'changed', 'c')
call histadd(':', 'echo two')
call setpos("'a", [1, 1])
let @/ = 'other'
rshada! f.shada
echo g:FOO string(g:BLOB) getreg('a') getregtype('a') getreg('b') getregtype('b') getreg('c') getregtype('c')
echo histget(':') histget('/') histget('=') histget('@') histget('>')
echo getpos("'a") getpos("'b") line('.') @/
echo map(copy(v:oldfiles), 'fnamemodify(v:val, ":t")')
"---
set shada='10,<50,s10,!,%,f1
file Xa
call setline(1, 'a')
wshada! f.shada
let v:oldfiles = []
rshada! f.shada
echo map(copy(v:oldfiles), 'fnamemodify(v:val, ":t")')
"---
set shada='10,<50,s10,!,%,f1
rshada missing.shada
"---
set shada='1,<50,s10,%,f0,c,h,:1,/1,=1,@1,>1
file Xa
call setline(1, ['a', 'b'])
let g:FOO = 'x'
let g:MIXed = 'y'
let g:K_L = 'z'
call histadd(':', ':one')
call histadd(':', ':two')
call histadd('/', '/one')
call histadd('/', '/two')
call histadd('=', '=one')
call histadd('=', '=two')
call histadd('@', '@one')
call histadd('@', '@two')
call histadd('>', '>one')
call histadd('>', '>two')
badd Xb
call setpos("'A", [2, 1])
let @/ = 'pat'
nohlsearch
wshada! f
function! D(file)
  let l = msgpackparse(readblob(a:file))
  let out = []
  let i = 0
  while i + 3 < len(l)
    let t = l[i]
    let b = l[i+3]
    if t == 1
      call add(out, 'h')
    elseif t == 2
      call add(out, 'sp:' . b.sp . ':' . get(b,'su','-') . ':' . get(b,'sh','-'))
    elseif t == 4
      call add(out, 'hist:' . string(b))
    elseif t == 5
      call add(out, 'reg:' . b.n)
    elseif t == 6
      call add(out, 'var:' . string(b))
    elseif t == 7 || t == 10 || t == 11
      call add(out, (t == 7 ? 'gmark:' : t == 10 ? 'lmark:' : 'change:') . get(b,'n',-1) . ':' . get(b,'l',1) . ':' . get(b,'c',0) . ':' . fnamemodify(b.f, ':t'))
    elseif t == 8
      call add(out, 'jump:' . get(b,'l',1) . ':' . get(b,'c',0) . ':' . fnamemodify(b.f, ':t'))
    elseif t == 9
      let s = []
      for e in b
        call add(s, get(e,'l',1) . ':' . get(e,'c',0) . ':' . fnamemodify(e.f, ':t'))
      endfor
      call add(out, 'bufs:' . string(s))
    endif
    let i += 4
  endwhile
  return out
endfunction
echo D('f')
"---
set shada='10,s0
file Xa
let g:FOO = 'x'
wshada! f.shada
echo len(readblob('f.shada'))
"---
set shada='10,<50,s1,!,%,f1
file Xa
let g:FOO = 'small'
let g:BIG = repeat('x', 2000)
call setreg('a', 'small', 'c')
call setreg('b', repeat('y', 2000), 'c')
call histadd(':', 'echo small')
call histadd(':', 'echo ' . repeat('z', 2000))
let @/ = repeat('p', 2000)
wshada! f
function! D(file)
  let l = msgpackparse(readblob(a:file))
  let out = []
  let i = 0
  while i + 3 < len(l)
    let t = l[i]
    let b = l[i+3]
    if t == 2
      call add(out, 'sp:' . len(b.sp))
    elseif t == 4
      call add(out, 'hist:' . string(b))
    elseif t == 5
      call add(out, 'reg:' . b.n . ':' . len(b.rc[0]))
    elseif t == 6
      call add(out, 'var:' . b[0] . ':' . len(b[1]))
    elseif t == 9
      call add(out, 'bufs:' . len(b))
    else
      call add(out, 't:' . t)
    endif
    let i += 4
  endwhile
  return out
endfunction
echo D('f')
"---
set shadafile=
set shada='10,<50,s10,!,%,f1,nXa.shada
file Xa
let g:FOO = 'via n'
wshada
echo filereadable('Xa.shada') len(readblob('Xa.shada')) > 0
let g:FOO = 'changed'
rshada
echo g:FOO
set shadafile=Yb.shada
let g:FOO = 'via shadafile'
wshada
echo filereadable('Yb.shada') len(readblob('Yb.shada')) > 0
set shadafile=NONE
wshada Zc.shada
wshada
echo filereadable('Zc.shada') filereadable('NONE')
"---
let &shada = "'10,<50,s10,!,%,f1,r" . getcwd()
file Xa
call setline(1, ['a'])
badd Xb
let g:FOO = 'kept'
let @/ = 'pat'
wshada! f
function! D(file)
  let l = msgpackparse(readblob(a:file))
  let out = []
  let i = 0
  while i + 3 < len(l)
    let t = l[i]
    let b = l[i+3]
    if t == 2
      call add(out, 'sp:' . b.sp)
    elseif t == 6
      call add(out, 'var:' . string(b))
    elseif t == 9
      let s = []
      for e in b
        call add(s, get(e,'l',1) . ':' . get(e,'c',0) . ':' . fnamemodify(e.f, ':t'))
      endfor
      call add(out, 'bufs:' . string(s))
    elseif t == 7 || t == 10 || t == 11
      call add(out, (t == 7 ? 'gmark' : t == 10 ? 'lmark' : 'change') . ':' . fnamemodify(b.f, ':t'))
    elseif t == 8
      call add(out, 'jump:' . fnamemodify(b.f, ':t'))
    else
      call add(out, 't:' . t)
    endif
    let i += 4
  endwhile
  return out
endfunction
echo D('f')
"---
let &shada = "'10,\"2,s10,!,%,f1"
file Xa
call setreg('a', "1\n2\n", 'l')
call setreg('b', "1\n2\n3\n", 'l')
call setreg('c', "1\n2\n3\n4\n", 'l')
call setreg('d', 'one', 'c')
wshada! f
function! D(file)
  let l = msgpackparse(readblob(a:file))
  let out = []
  let i = 0
  while i + 3 < len(l)
    let t = l[i]
    let b = l[i+3]
    if t == 5
      call add(out, 'reg:' . b.n . ':' . string(b.rc))
    endif
    let i += 4
  endwhile
  return out
endfunction
echo D('f')
"---
file Xa
call setline(1, ['a', 'b', 'c'])
let fa = expand('%:p')
function! E(t, ts, body)
  let b = msgpackdump([a:body], 'B')
  return msgpackdump([a:t, a:ts, len(b)], 'B') + b
endfunction
function! W(file, items)
  let b = 0z
  for e in a:items
    let b = b + e
  endfor
  call writefile(b, a:file, 'b')
endfunction
call W('f.shada', [E(2,100,{'sp':'oldpat','xx':123}), E(10,100,{'n':109,'l':2,'f':fa}), E(10,100,{'n':110,'l':3,'f':fa}), E(10,100,{'n':111,'l':1,'f':getcwd().'/Xb'}), E(11,100,{'l':3,'f':fa}), E(6,100,['x',42,99]), E(4,100,[0,'histx',77]), E(99,100,[1,2])])
let v:oldfiles = []
rshada! f.shada
echo @/ getpos("'m") g:x histget(':') map(copy(v:oldfiles), 'fnamemodify(v:val, ":t")')
wshada f.shada
let l = msgpackparse(readblob('f.shada'))
let out = []
let i = 0
while i + 3 < len(l)
  let t = l[i]
  let b = l[i+3]
  if t == 2
    call add(out, 'sp:' . b.sp . ':' . get(b,'xx',0))
  elseif t == 99
    call add(out, 'unk:' . string(b))
  elseif t == 6 && b[0] == 'x'
    call add(out, 'var:' . string(b))
  elseif t == 4 && b[1] == 'histx'
    call add(out, 'hist:' . string(b))
  endif
  let i += 4
endwhile
echo out
"---
set shada='10,<50,s10,!,%,f1
file Xa
call setline(1, ['a', 'b', 'c'])
let fa = expand('%:p')
function! E(t, ts, body)
  let b = msgpackdump([a:body], 'B')
  return msgpackdump([a:t, a:ts, len(b)], 'B') + b
endfunction
function! W(file, items)
  let b = 0z
  for e in a:items
    let b = b + e
  endfor
  call writefile(b, a:file, 'b')
endfunction
call setreg('a', 'nowa', 'c')
call setreg('b', 'nowb', 'c')
let @/ = 'nowpat'
call setpos("'A", [1, 1])
call setpos("'B", [1, 1])
call setpos("'m", [1, 1])
call setpos("'n", [1, 1])
let g:FOO = 'nowvar'
let g:BAR = 'nowbar'
call histadd(':', 'histnow')
call W('f.shada', [E(5,100,{'n':97,'rc':['old']}), E(5,4000000000,{'n':98,'rc':['future']}), E(2,4000000000,{'sp':'future','su':v:false,'ss':v:false,'sh':v:false}), E(7,4000000000,{'n':65,'l':3,'f':fa}), E(7,100,{'n':66,'l':3,'f':fa}), E(10,4000000000,{'n':109,'l':3,'f':fa}), E(10,100,{'n':110,'l':3,'f':fa}), E(6,100,['FOO','oldvar']), E(6,100,['BAR','oldbar']), E(6,100,['OLDONLY','keptonly']), E(4,100,[0,'histpast']), E(4,4000000000,[0,'histfuture'])])
wshada f.shada
call setreg('a', 'x', 'c')
call setreg('b', 'x', 'c')
let @/ = 'x'
call setpos("'A", [1, 1])
call setpos("'B", [1, 1])
call setpos("'m", [1, 1])
call setpos("'n", [1, 1])
let g:FOO = 'x'
let g:BAR = 'x'
unlet! g:OLDONLY
call histdel(':')
rshada! f.shada
echo getreg('a') getreg('b') @/ getpos("'A") getpos("'B") getpos("'m") getpos("'n") g:FOO g:BAR g:OLDONLY
echo map(range(1,3), 'histget(":", v:val)')
"---
set shada='10,<50,s10,!,%,f1
file Xa
call setline(1, ['a', 'b', 'c'])
let fa = expand('%:p')
function! E(t, ts, body)
  let b = msgpackdump([a:body], 'B')
  return msgpackdump([a:t, a:ts, len(b)], 'B') + b
endfunction
function! W(file, items)
  let b = 0z
  for e in a:items
    let b = b + e
  endfor
  call writefile(b, a:file, 'b')
endfunction
call W('f.shada', [E(5,100,{'n':97,'rc':['old']}), E(2,100,{'sp':'oldpat'}), E(7,100,{'n':65,'l':3,'f':fa}), E(10,100,{'n':109,'l':3,'f':fa}), E(6,100,['FOO','oldvar'])])
call setreg('a', 'new', 'c')
let @/ = 'newpat'
call setpos("'A", [1, 1])
call setpos("'m", [1, 1])
let g:FOO = 'newvar'
let v:oldfiles = []
rshada f.shada
echo getreg('a') @/ getpos("'A") getpos("'m") g:FOO map(copy(v:oldfiles), 'fnamemodify(v:val, ":t")')
rshada! f.shada
echo getreg('a') @/ getpos("'A") getpos("'m") g:FOO
"---
set shada='10,<50,s10,!,%,f1
file Xa
call setline(1, 'a')
let g:FOO = 'kept'
call setreg('a', 'old', 'c')
wshada! f
unlet g:FOO
let g:BAR = 'new'
call setreg('a', 'new', 'c')
wshada f
let g:FOO = 'cleared'
let g:BAR = 'cleared'
call setreg('a', 'cleared', 'c')
rshada! f
echo g:FOO g:BAR getreg('a')
unlet g:BAR
wshada! f
let g:FOO = 'cleared'
let g:BAR = 'cleared'
call setreg('a', 'cleared', 'c')
rshada! f
echo g:FOO g:BAR getreg('a')
"---
set shada='10,<50,s10,!,%1,f1
file Xa
badd Xb
let g:FOO = 1
wshada! one.shada
function! D(file)
  let l = msgpackparse(readblob(a:file))
  let out = []
  let i = 0
  while i + 3 < len(l)
    if l[i] == 9
      let s = []
      for e in l[i+3]
        call add(s, fnamemodify(e.f, ':t'))
      endfor
      call add(out, 'bufs:' . string(s))
    endif
    let i += 4
  endwhile
  return out
endfunction
echo D('one.shada')
set shada='10,<50,s10,!,%0,f1
wshada! zero.shada
echo D('zero.shada')
set shada='10,<50,s10,!
wshada! none.shada
echo D('none.shada')
"---
file Xa
call writefile(['hello'], 'f.shada')
wshada f.shada
echo readfile('f.shada') filereadable('f.shada.tmp.a')
"---
file Xa
call setline(1, ['a'])
wshada! ro.shada
let before = readblob('ro.shada')
call setfperm('ro.shada', 'r--------')
wshada ro.shada
echo readblob('ro.shada') == before filereadable('ro.shada.tmp.a')
call setfperm('ro.shada', 'rw-------')
"---
file Xa
call setline(1, ['a'])
wshada! e.shada
let before = readblob('e.shada')
for i in range(26)
  call writefile([], 'e.shada.tmp.' . nr2char(97 + i))
endfor
wshada e.shada
echo readblob('e.shada') == before
"---
function! Eraw(t, ts, body)
  return msgpackdump([a:t, a:ts, len(a:body)], 'B') + a:body
endfunction
let g:FOO = 'before'
let bad = Eraw(2, 100, msgpackdump([1], 'B')) + Eraw(6, 100, msgpackdump([['FOO', 'ok']], 'B'))
call writefile(bad, 'bad.shada', 'b')
rshada! bad.shada
echo g:FOO
call writefile(msgpackdump([1, 100, 50], 'B') + 0z01, 'short.shada', 'b')
rshada! short.shada
echo g:FOO
"---
set shada='10,<50,s10,!,%,f1
file Xa
call setline(1, ['a', 'b', 'c'])
let fa = expand('%:p')
let fb = getcwd() . '/Xb'
function! E(t, ts, body)
  let b = msgpackdump([a:body], 'B')
  return msgpackdump([a:t, a:ts, len(b)], 'B') + b
endfunction
function! W(file, items)
  let b = 0z
  for e in a:items
    let b = b + e
  endfor
  call writefile(b, a:file, 'b')
endfunction
call W('f.shada', [E(7,100,{'n':65,'l':2,'f':fa}), E(7,100,{'n':66,'l':3,'f':fb}), E(8,100,{'l':2,'f':fb})])
rshada! f.shada
echo map(getmarklist(), {_, v -> get(v,'file','') ==# '' ? v.mark : [v.mark, fnamemodify(v.file, ':t'), v.pos[0], v.pos[1]]})
echo substitute(execute('marks'), getcwd(), '{root}', 'g')
edit Xb
echo map(getmarklist(), {_, v -> [v.mark, v.pos[0], v.pos[1]]})
echo map(getjumplist()[0], {_, v -> [v.lnum, v.col, v.bufnr]})
"---
set shada='10,<50,s10,!,%,f1
file Xa
call setline(1, ['a', 'b', 'c'])
let fb = getcwd() . '/Xb'
function! E(t, ts, body)
  let b = msgpackdump([a:body], 'B')
  return msgpackdump([a:t, a:ts, len(b)], 'B') + b
endfunction
call writefile(E(7,100,{'n':66,'l':3,'f':fb}), 'f.shada', 'b')
rshada! f.shada
echo getpos("'B")
echo bufexists('Xb') getbufinfo(bufnr('Xb'))[0].listed
"---
let g:hex = '01cf000000006b2901f04685a967656e657261746f72c40372696da776657273696f6ec40a52494d2076302e312e30a96d61785f6b627974650aa3706964cd4545a8656e636f64696e67c4057574662d3809cf000000006b2901f0019006cf000000006b2901f01392c403464f4fc40b72696d2d6578616d706c6506cf000000006b2901f00c93c404424c4f42c40201020a05cf000000006b2901f00f82a2726391c40568656c6c6fa16e6105cf000000006b2901f01683a2726392c4036f6e65c40374776fa16e62a272740105cf000000006b2901f01884a2726392c4026162c4026364a16e63a2727402a272770102cf000000006b2901f01382a27370c409736561726368706174a27363c302cf000000006b2901f01384a27370c40178a27375c2a27363c3a27373c303cf000000006b2901f00491c4017904cf000000006b2901f00b9200c4076563686f20686904cf000000006b2901f0089301c4037061740004cf000000006b2901f0069301c401780004cf000000006b2901f0079202c403312b3104cf000000006b2901f0079203c403696e7304cf000000006b2901f0079204c403646267'
call writefile(eval('0z' . g:hex), 'rim.shada', 'b')
set shada='10,<50,s10,!,%,f1
rshada! rim.shada
echo g:FOO string(g:BLOB) getreg('a') getregtype('a') getreg('b') getregtype('b') getreg('c') getregtype('c')
echo histget(':') histget('/') histget('=') histget('@') histget('>')
echo @/
call setline(1, ['xx'])
silent &
echo getline(1)
"---
let v:oldfiles = []
oldfiles
echo 'after'
"---
let v:oldfiles = []
browse oldfiles
echo bufname()
"---
let v:oldfiles = ['a.txt', 'sub/b.txt', 'c.txt']
oldfiles
"---
let v:oldfiles = ['a.txt', 'sub/b.txt', 'c.txt']
filter /b/ oldfiles
filter! /b/ oldfiles
filter /zzz/ oldfiles
echo 'end'
"---
let v:oldfiles = ['a.txt', 'sub/b.txt', 'c.txt']
let g:out = execute('oldfiles')
echo string(g:out)
messages
"---
let v:oldfiles = []
let g:out = execute('oldfiles')
echo string(g:out)
messages
"---
call mkdir('sub', 'p')
call writefile(['bee'], 'sub/b.txt')
let v:oldfiles = ['a.txt', 'sub/b.txt', 'c.txt']
call feedkeys("2\r", 't')
browse oldfiles
echo bufname() getline(1)
"---
let v:oldfiles = ['a.txt', 'sub/b.txt', 'c.txt']
call feedkeys("\r", 't')
browse oldfiles
echo bufname()
"---
let v:oldfiles = ['a.txt', 'sub/b.txt', 'c.txt']
call feedkeys("q", 't')
browse oldfiles
echo bufname()
"---
let v:oldfiles = ['a.txt', 'b.txt']
call feedkeys("5\r", 't')
browse oldfiles
echo bufname()
"---
let v:oldfiles = ['a.txt', 'b.txt']
let g:out = execute('call feedkeys("1\r", "t") | browse oldfiles')
echo string(g:out) bufname()
