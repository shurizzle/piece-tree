echo {"zeta":1,"alpha":2,"mid":3,"b":4}
"---
echo {"b":4,"mid":3,"alpha":2,"zeta":1}
"---
let d = {"zeta":1,"alpha":2,"mid":3,"b":4}
echo keys(d)
echo values(d)
echo items(d)
echo string(d)
"---
let d = {}
for i in range(40)
  let d['k' .. i] = i
endfor
echo keys(d)
"---
let d = {}
for i in range(40)
  let d['k' .. i] = i
endfor
for i in range(0, 39, 3)
  call remove(d, 'k' .. i)
endfor
echo keys(d)
let d.new1 = 1
let d.zz = 2
echo keys(d)
"---
let d = {}
for i in range(200)
  let d[string(i * 7)] = i
endfor
for i in range(190)
  unlet d[string(i * 7)]
endfor
echo d
let d.x = 1
echo d
"---
let d = {}
for i in range(30)
  let d['v' .. i] = i
endfor
call filter(d, 'v:val % 4 == 0')
echo d
let d.after = 1
echo keys(d)
"---
let d = {}
for i in range(30)
  let d['v' .. i] = i
endfor
for i in range(30)
  if i % 4 != 0
    unlet d['v' .. i]
  endif
endfor
echo d
let d.after = 1
echo keys(d)
"---
let d = {}
for i in range(25)
  let d['a' .. i] = i
endfor
for i in range(20)
  unlet d['a' .. i]
endfor
echo d
echo copy(d)
echo deepcopy(d)
"---
let d = {'ab': 1, 'ba': 2, 'Ab': 3, 'bA': 4, 'a': 5, 'b': 6, 'c': 7}
echo d
echo json_encode(d)
echo map(copy(d), 'v:key')
echo mapnew(d, 'v:val * 2')
"---
let d = {'x': 1, 'y': 2}
call extend(d, {'q': 3, 'p': 4, 'zz': 5, 'aa': 6})
echo d
for [k, v] in items(d)
  echon k v ' '
endfor
"---
let g:Zeta = 1
let g:alpha = 2
let g:mid = 3
let g:b = 4
echo filter(copy(g:), 'index(["Zeta", "alpha", "mid", "b"], v:key) >= 0')
"---
let b:one = 1
let b:two = 2
let b:three = 3
let b:four = 4
echo keys(filter(copy(b:), 'v:key !~ "^changedtick$"'))
let w:p = 1
let w:q = 2
let w:longer = 3
echo w:
let t:m = 1
let t:n = 2
let t:o = 3
echo t:
"---
function F(...)
  let l:zeta = 1
  let l:alpha = 2
  echo l:
  echo a:
endfunction
call F(1, 2, 3)
"---
let d = {}
for w in split('the quick brown fox jumps over the lazy dog and keeps running far away from here')
  let d[w] = len(w)
endfor
echo d
echo json_decode(json_encode(d))
echo msgpackparse(msgpackdump([d], 'B'))
"---
let d = json_decode('{"zeta":1,"alpha":2,"mid":3,"b":4,"c":5}')
echo d
"---
let d = {}
for i in range(1100)
  let d[i] = i
endfor
for i in range(1050)
  unlet d[i]
endfor
echo keys(d)
