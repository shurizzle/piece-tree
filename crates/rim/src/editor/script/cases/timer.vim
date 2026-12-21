function! Rec(id) abort
  call add(g:seen, [a:id, state('c')])
endfunction
function! Info(id) abort
  let out = []
  for t in timer_info(a:id)
    call add(out, [t.id, t.time, t.paused, t.repeat, type(t.callback), string(t.callback)])
  endfor
  return out
endfunction
function! All() abort
  return map(sort(timer_info(), {a, b -> a.id - b.id}), {_, t -> [t.id, t.time, t.paused, t.repeat]})
endfunction
let g:seen = []
let g:t = timer_start(10, 'Rec')
echo has('timers') string(Info(g:t))
sleep 100m
echo string(g:seen) string(All())
call timer_stopall()
"---
function! Rec(id) abort
  call add(g:seen, [a:id, state('c')])
endfunction
function! Info(id) abort
  let out = []
  for t in timer_info(a:id)
    call add(out, [t.id, t.time, t.paused, t.repeat, type(t.callback), string(t.callback)])
  endfor
  return out
endfunction
function! All() abort
  return map(sort(timer_info(), {a, b -> a.id - b.id}), {_, t -> [t.id, t.time, t.paused, t.repeat]})
endfunction
let g:seen = []
let g:t = timer_start(10, 'Rec', {'repeat': 3})
echo string(Info(g:t)) string(All())
sleep 150m
echo string(g:seen) string(Info(g:t)) string(All())
"---
function! Stop2(id) abort
  call add(g:seen, a:id)
  if len(g:seen) == 2
    call timer_stop(a:id)
  endif
endfunction
function! Info(id) abort
  let out = []
  for t in timer_info(a:id)
    call add(out, [t.id, t.time, t.paused, t.repeat, type(t.callback), string(t.callback)])
  endfor
  return out
endfunction
function! All() abort
  return map(sort(timer_info(), {a, b -> a.id - b.id}), {_, t -> [t.id, t.time, t.paused, t.repeat]})
endfunction
let g:seen = []
let g:r0 = timer_start(10, 'Stop2', {'repeat': 0})
let g:rn = timer_start(10, 'Stop2', {'repeat': -5})
echo string(Info(g:r0)) string(Info(g:rn))
sleep 200m
echo string(g:seen) string(All())
"---
function! Tick(id) abort
  call add(g:seen, a:id)
endfunction
function! Info(id) abort
  let out = []
  for t in timer_info(a:id)
    call add(out, [t.id, t.time, t.paused, t.repeat, type(t.callback), string(t.callback)])
  endfor
  return out
endfunction
function! All() abort
  return map(sort(timer_info(), {a, b -> a.id - b.id}), {_, t -> [t.id, t.time, t.paused, t.repeat]})
endfunction
let g:seen = []
let g:t = timer_start(10, 'Tick', {'repeat': 3})
call timer_pause(g:t, 1)
echo 'paused' string(Info(g:t))
sleep 100m
echo 'after pause' string(g:seen)
call timer_pause(g:t, 0)
sleep 150m
echo 'resumed' string(g:seen) string(Info(g:t))
"---
function! PauseTick(id) abort
  call add(g:seen, a:id)
  if len(g:seen) == 1
    call timer_pause(a:id, 1)
  endif
endfunction
function! Info(id) abort
  let out = []
  for t in timer_info(a:id)
    call add(out, [t.id, t.time, t.paused, t.repeat, type(t.callback), string(t.callback)])
  endfor
  return out
endfunction
let g:seen = []
let g:t = timer_start(10, 'PauseTick', {'repeat': 3})
sleep 100m
echo 'p1' string(g:seen) string(Info(g:t))
call timer_pause(g:t, 0)
sleep 150m
echo 'p2' string(g:seen) string(Info(g:t))
"---
function! Info(id) abort
  let out = []
  for t in timer_info(a:id)
    call add(out, [t.id, t.time, t.paused, t.repeat, type(t.callback), string(t.callback)])
  endfor
  return out
endfunction
function! All() abort
  return map(sort(timer_info(), {a, b -> a.id - b.id}), {_, t -> [t.id, t.time, t.paused, t.repeat]})
endfunction
let g:info = []
function! Self(id) abort
  call add(g:info, Info(a:id))
  call timer_stop(a:id)
  call add(g:info, Info(a:id))
endfunction
call timer_start(10, 'Self')
sleep 100m
echo string(g:info) string(All())
"---
function! Rec(id) abort
  call add(g:seen, a:id)
endfunction
function! Info(id) abort
  let out = []
  for t in timer_info(a:id)
    call add(out, [t.id, t.time, t.paused, t.repeat, type(t.callback), string(t.callback)])
  endfor
  return out
endfunction
function! All() abort
  return map(sort(timer_info(), {a, b -> a.id - b.id}), {_, t -> [t.id, t.time, t.paused, t.repeat]})
endfunction
let g:seen = []
let g:t = timer_start(1000, 'Rec', {'repeat': 2})
echo string(Info(g:t))
call timer_pause(g:t, 1)
echo string(Info(g:t))
call timer_pause(g:t, 0)
call timer_stop(g:t)
echo string(Info(g:t)) string(All())
"---
function! One(id) abort
  call add(g:seen, ['one', a:id])
endfunction
function! Two(id, x) abort
  call add(g:seen, ['two', a:id, a:x])
endfunction
function! Info(id) abort
  let out = []
  for t in timer_info(a:id)
    call add(out, [t.id, t.time, t.paused, t.repeat, type(t.callback), string(t.callback)])
  endfor
  return out
endfunction
function! All() abort
  return map(sort(timer_info(), {a, b -> a.id - b.id}), {_, t -> [t.id, t.time, t.paused, t.repeat]})
endfunction
let g:seen = []
let g:a = timer_start(10, 'One')
let g:b = timer_start(10, function('Two', ['p']))
let g:c = timer_start(10, {id -> add(g:seen, ['lambda', id])})
let g:d = timer_start(10, '')
let g:e = timer_start(10, v:null)
let g:f = timer_start(10, 0)
echo 'ids' string([g:a, g:b, g:c, g:d, g:e, g:f])
echo 'b' string(Info(g:b))
echo 'none' string(Info(g:d)) string(Info(g:e)) string(Info(g:f))
sleep 100m
echo 'seen' string(g:seen) 'all' string(All())
"---
let g:out = []
function! Inner(id) abort
  call add(g:out, ['inner', state('c')])
endfunction
function! Outer(id) abort
  call add(g:out, ['outer', state('c')])
  call timer_start(0, 'Inner')
  sleep 50m
  call add(g:out, ['outer after', state('c')])
endfunction
call timer_start(10, 'Outer')
sleep 100m
echo string(g:out)
"---
function! Bad(id) abort
  let g:bad = a:id
  call NoSuch()
endfunction
function! All() abort
  return map(sort(timer_info(), {a, b -> a.id - b.id}), {_, t -> [t.id, t.time, t.paused, t.repeat]})
endfunction
let g:bad = 0
let g:t = timer_start(10, 'Bad', {'repeat': 10})
sleep 150m
echo 'bad' g:bad string(All())
"---
let g:t = timer_start(10, 'NoSuch', {'repeat': 5})
sleep 150m
echo 'unknown' string(timer_info())
"---
function! Rec(id) abort
  call add(g:seen, a:id)
endfunction
let g:seen = []
echo timer_start(10, '1x')
echo timer_start(10, [])
echo timer_start(10, {}, {})
echo timer_start(10, 'Rec', [])
echo timer_start(10, 'Rec', {'x': 1})
echo timer_info([])
echo timer_info('x')
echo timer_info(1, 2)
echo timer_pause([], 0)
echo timer_pause(1, [])
echo timer_stop([])
echo timer_stop(99)
echo timer_stopall(1)
call timer_stopall()
echo timer_info()
"---
function! Rec(id) abort
  call add(g:seen, a:id)
endfunction
let g:seen = []
let g:t = timer_start([], 'Rec')
echo g:t
call timer_stop(g:t)
echo timer_info()
"---
function! Zero(id) abort
  call add(g:seen, a:id)
endfunction
function! Info(id) abort
  let out = []
  for t in timer_info(a:id)
    call add(out, [t.id, t.time, t.paused, t.repeat, type(t.callback), string(t.callback)])
  endfor
  return out
endfunction
let g:seen = []
let g:t = timer_start(0, 'Zero', {'repeat': 2})
echo string(Info(g:t))
sleep 50m
echo string(g:seen) string(timer_info())
"---
function! Rec(id) abort
  call add(g:seen, a:id)
endfunction
function! Info(id) abort
  let out = []
  for t in timer_info(a:id)
    call add(out, [t.id, t.time, t.paused, t.repeat, type(t.callback), string(t.callback)])
  endfor
  return out
endfunction
function! All() abort
  return map(sort(timer_info(), {a, b -> a.id - b.id}), {_, t -> [t.id, t.time, t.paused, t.repeat]})
endfunction
let g:seen = []
let g:t = timer_start(-5, 'Rec')
echo string(Info(g:t))
sleep 50m
echo string(g:seen) string(All())
call timer_stopall()
echo string(All())
"---
function! s:Loc(id) abort
  let g:loc = a:id
endfunction
let g:loc = 0
let g:t = timer_start(10, 's:Loc')
let g:u = timer_start(10, '<SID>Loc')
sleep 100m
echo g:loc g:u string(g:loc == g:u) string(timer_info())
"---
function! Rec(id) abort
  call add(g:seen, a:id)
endfunction
let g:seen = []
let g:t = timer_start('10', 'Rec')
sleep 100m
echo string(g:seen) string(timer_info())
"---
function! All() abort
  return map(sort(timer_info(), {a, b -> a.id - b.id}), {_, t -> [t.id, t.time, t.paused, t.repeat]})
endfunction
let g:a = timer_start(1000, 'All')
let g:b = timer_start(2000, 'All', {'repeat': 4})
echo string(All())
call timer_stop(g:a)
echo string(All()) string(map(timer_info(g:a), '[v:val.id, v:val.time]')) string(map(timer_info(g:b), '[v:val.id, v:val.time, v:val.repeat]'))
call timer_stopall()
echo string(All())
"---
function! Say(id) abort
  echomsg 'timer came ' . a:id
endfunction
call timer_start(10, 'Say')
sleep 100m
echo 'after'
"---
function! S(id) abort
  let g:st = state()
  let g:stc = state('c')
  let g:sto = state('oc')
endfunction
call timer_start(10, 'S')
sleep 100m
echo g:st g:stc g:sto
"---
let g:tc = 0
let g:caught = ''
function! ErrTry(id) abort
  let g:tc += 1
  try
    call NoSuch()
  catch
    let g:caught = v:exception
  endtry
endfunction
call timer_start(10, 'ErrTry', {'repeat': 4})
sleep 200m
echo 'try' g:tc g:caught string(timer_info())
"---
let g:fl = []
function! FL(id) abort
  call add(g:fl, [a:firstline, a:lastline])
endfunction
call setline(1, ['a', 'b', 'c', 'd', 'e'])
call cursor(3, 1)
call timer_start(10, 'FL')
sleep 100m
echo 'fl' string(g:fl)
"---
function! Two(id, x) abort
endfunction
call timer_start(10, 'Two')
sleep 100m
echo 'arity' string(timer_info())
"---
let g:t = timer_start(10, '', {'repeat': 2})
sleep 100m
echo 'empty' string(timer_info(g:t))
"---
function! S(id) abort
  let g:zseen = get(g:, 'zseen', 0) + 1
endfunction
let g:zseen = 0
let g:z = timer_start(0, 'S', {'repeat': 5})
call timer_pause(g:z, 1)
sleep 50m
echo 'z' g:zseen string(map(timer_info(g:z), '[v:val.id, v:val.time, v:val.paused, v:val.repeat]'))
call timer_pause(g:z, 0)
sleep 100m
echo 'z2' g:zseen string(timer_info(g:z))
"---
function! Kill(id) abort
  call timer_stopall()
endfunction
function! S(id) abort
endfunction
let g:t2 = timer_start(10, 'Kill', {'repeat': 3})
let g:t3 = timer_start(20, 'S', {'repeat': 3})
sleep 100m
echo 'kill' string(timer_info())
"---
let g:tc = 0
function! Throw(id) abort
  let g:tc += 1
  throw 'boom'
endfunction
call timer_start(10, 'Throw', {'repeat': 5})
sleep 150m
echo 'throw' g:tc string(timer_info())
"---
function! PauseNote(id) abort
  let g:pn = get(g:, 'pn', 0) + 1
  call timer_pause(a:id, 1)
endfunction
let g:pn = 0
let g:t = timer_start(10, 'PauseNote', {'repeat': 3})
sleep 100m
echo 'pn' g:pn string(map(timer_info(g:t), '[v:val.id, v:val.paused, v:val.repeat]'))
call timer_stop(g:t)
echo 'stopped' string(timer_info())
"---
function! Rec(id) abort
endfunction
sandbox echo timer_start(10, 'Rec')
echo timer_info()
echo timer_start(10, 'Rec')
echo string(map(timer_info(), '[v:val.id, v:val.time]'))
call timer_stopall()
