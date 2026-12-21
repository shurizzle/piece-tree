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
      call add(out, 'h:' . body.generator . ':' . body.max_kbyte . ':' . body.encoding . ':' . body.version)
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
