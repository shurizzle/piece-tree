echo len(0z) empty(0z) string(0z) type(0z)
"---
echo copy(0z) deepcopy(0z) 0z is copy(0z)
"---
echo reverse(copy(0z))
"---
let b = 0z
echo reverse(b) b
"---
echo items(0z)
"---
echo blob2list(0z)
"---
echo list2blob(blob2list(0z))
"---
echo repeat(0z, 0) repeat(0z, 1) repeat(0z, 3) repeat(0z, -1)
"---
echo map(copy(0z), 'v:val + 1')
"---
echo mapnew(0z, 'v:val + v:key')
"---
echo filter(copy(0z), 'v:val > 0')
"---
echo filter(copy(0z), 'v:key % 2')
"---
let g:r = []
call foreach(0z, 'call add(g:r, [v:key, v:val])')
echo g:r
"---
echo map(copy(0z), '"a"')
"---
echo map(copy(0z), '[1]')
"---
echo map(copy(0z), 'v:true')
"---
echo map(copy(0z), '300')
"---
echo map(copy(0z), 'v:val == 1')
"---
echo filter(copy(0z), 'v:val')
"---
echo filter(copy(0z), '[]')
"---
echo filter(copy(0z), '"a"')
"---
echo map(0z, {k, v -> v * 2})
"---
echo map(0z, {k, v -> k})
"---
echo map(0z, 'nosuch')
"---
echo filter(0z, 0)
"---
echo filter(0z, 1)
"---
let b = 0z
lockvar b
call filter(b, 1)
echo b
"---
let b = 0z
lockvar b
call map(b, 'v:val')
echo b
"---
let b = 0z
call map(b, 'add(b, 1)')
echo b
"---
let b = 0z
call filter(b, 'remove(b, 0)')
echo b
"---
let b = 0z
lockvar b
echo islocked('b') add(b, 1) b
"---
let b = 0z
lockvar b
call insert(b, 1)
"---
let b = 0z
lockvar b
call remove(b, 0)
"---
let b = 0z
lockvar b
echo reverse(b)
"---
let b = 0z
lockvar b
let b[0] = 1
"---
let b = 0z
lockvar b
let b += 0z01
"---
let b = 0z
lockvar b
let b = 0z01
echo b
"---
let b = 0z
lockvar 0 b
let b[0] = 1
echo b
"---
let b = 0z
lockvar 1 b
let b = 0z01
let b[0] = 1
echo b
"---
let b = 0z
lockvar 2 b
let b[0] = 1
echo b
"---
let b = 0z
lockvar! b
unlockvar b
let b[0] = 1
echo b
"---
let b = 0z
let l = [b]
lockvar 3 l
let l[0][0] = 1
"---
let b = 0z
let l = [b]
lockvar 3 l
echo islocked('l[0]') islocked('b')
"---
const b = 0z
let b[0] = 1
"---
const b = 0z
echo b
let b += 0z01
"---
echo reduce(0z, {a, v -> a + v})
"---
echo reduce(0z, {a, v -> a + v}, 0)
"---
echo reduce(0z, {a, v -> add(a, v)}, [])
"---
echo get(0z, 0) get(0z, 1) get(0z, -1) get(0z, 9) get(0z, 'a') get(0z, 9, 5)
"---
echo index(0z, 1) index(0z, 0) index(0z, 255) index(0z, 1, 1) index(0z, 0, -1) index(0z, 0, 9) index(0z, '1')
"---
echo count(0z, 1)
"---
echo join(0z)
"---
echo sort(0z)
"---
echo uniq(0z)
"---
echo extend(0z, 0z)
"---
echo flatten(0z)
"---
echo max(0z) min(0z)
"---
echo call('len', [0z])
"---
echo printf('%s', 0z)
"---
echo printf('%d', 0z)
"---
echo printf('%x', 0z)
"---
echo 0z . ''
"---
echo str2nr(0z) str2float(0z)
"---
echo abs(0z)
"---
echo float2nr(0z)
"---
echo escape(0z, 'a')
"---
echo split(0z)
"---
echo strlen(0z)
"---
echo has_key(0z, 'a')
"---
echo keys(0z)
"---
echo values(0z)
"---
echo islocked(0z)
"---
echo exists(0z)
"---
echo setline(1, 0z)
"---
echo append(0, 0z)
"---
echo setreg('a', 0z)
"---
echo getline(0z)
"---
echo 0z[0]
"---
echo 0z[0:]
"---
echo 0z[:0]
"---
echo 0z[-1:]
"---
echo 0z->len()->string()
"---
echo 0z->add(1)
"---
echo 0z->insert(7)
"---
echo 0z->insert(7, 1)
"---
echo 0z->insert(7, 9)
"---
echo 0z->insert(300)
"---
echo 0z->insert(-1)
"---
echo 0z->insert('a')
"---
echo 0z->insert(1, 'a')
"---
echo 0z->insert(1, -1)
"---
echo 0z->remove(0)
"---
echo 0z->remove(-1)
"---
echo 0z->remove(9)
"---
echo 0z->remove(0, 1)
"---
echo 0z->remove(1, 0)
"---
echo 0z->remove(0, -1)
"---
echo 0z->remove(0, 9)
"---
echo 0z->remove('a')
"---
echo 0z->add('a')
"---
echo 0z->add(256)
"---
echo 0z->add(-1)
"---
echo 0z->add([])
"---
echo 0z->add(v:true)
"---
echo 0z->add(1.5)
"---
let b = 0z
call add(b, 300)
echo b
"---
let b = 0z
call add(b, -1)
echo b
"---
let b = 0z
call add(b, v:true)
echo b
"---
let b = 0z
call add(b, '12')
echo b
"---
for x in 0z
 echo x
endfor
"---
for x in 0z
 let x = 1
endfor
echo 0z
"---
let b = 0z
for x in b
 call add(b, 1)
 if len(b) > 12 | break | endif
endfor
echo b
"---
let b = 0z
for x in b
 call remove(b, 0)
endfor
echo b
"---
for [a, b] in 0z
 echo a b
endfor
"---
for x in 0z | echo x | endfor
"---
echo reverse(0z)
"---
try | echo 0z[9] | catch | echo v:exception | endtry
"---
try | call remove(0z, 9) | catch | echo v:exception | endtry
"---
try | echo 0z01 + 1 | catch | echo v:exception | endtry
"---
echo writefile(0z, 'bf') readblob('bf') readblob('bf') == 0z
"---
call writefile(0z, 'bf', 'a')
call writefile(0z, 'bf', 'a')
echo readblob('bf')
"---
call writefile(0z, 'bf', 'b')
echo readblob('bf')
"---
call writefile(0z, 'bf', 'x')
"---
call writefile(0z, '')
"---
call writefile(blob2list(0z), 'bf')
echo readblob('bf')
"---
call writefile(['abc'], 'bf')
echo readblob('bf') readblob('bf', 1) readblob('bf', 1, 1) readblob('bf', -1) readblob('bf', -2, 1) readblob('bf', 9) readblob('bf', -9) readblob('bf', 0, 0) readblob('bf', 0, -1) readblob('bf', 1, 99) readblob('bf', 'a')
"---
echo readblob('nosuchfile') readblob('.') readblob('')
"---
echo readblob(0z01)
"---
echo readblob()
"---
echo list2blob(0z)
"---
echo list2blob([1, 2, 3]) list2blob([]) list2blob([256]) list2blob([-1]) list2blob(['a']) list2blob(['12']) list2blob([[]]) list2blob([1.5]) list2blob([v:true]) list2blob([v:null]) list2blob(v:_null_list)
"---
echo blob2list(0z) blob2list([1]) blob2list('a')
"---
echo blob2list()
"---
echo list2blob()
"---
echo list2blob(1, 2)
"---
echo list2blob({})
"---
echo blob2list(1)
"---
echo mapnew(0z, 'v:val')
"---
echo mapnew(0z, '"a"')
"---
echo 0z == v:_null_blob 0z is v:_null_blob
"---
echo empty(deepcopy(0z)) string(deepcopy(0z, 1))
"---
echo [0z] == [0z] {'a': 0z} == {'a': 0z} [0z] is [0z]
"---
let l = [0z]
let m = copy(l)
call add(m[0], 9)
echo l m
"---
let l = [0z]
let m = deepcopy(l)
call add(m[0], 9)
echo l m
"---
let d = {'a': 0z}
let e = copy(d)
call add(e.a, 7)
echo d e
"---
echo 0z->copy()->len()
"---
echo 0z0102->len() 0z0102->get(1)
"---
echo get(0z, 0, 'x')
"---
echo get(0z, 'a', 'x')
"---
echo get(0z, 5, 'x')
"---
echo get(0z, [], 'x')
"---
echo get(0z)
"---
echo get(0z, 1, 2, 3)
"---
echo type(0z) == v:t_blob
"---
echo (type(0z) == 10)
"---
echo 0z ?? 'x'
"---
echo !0z
"---
echo 0z ? 'y' : 'n'
"---
echo 0z && 1
"---
if 0z | echo 'true' | else | echo 'false' | endif
"---
while 0z | echo 'loop' | break | endwhile
"---
let x = 0z ? 1 : 0
echo x
"---
echo 0z->string()
"---
echo string(0z) . 'x'
"---
echo [string(0z)]
"---
echo '' . string(0z)
"---
echo len(string(0z))
"---
echo eval(string(0z)) == 0z
"---
echo execute('echo 0z')
"---
echomsg 0z
"---
echon 0z
"---
echo 0z
"---
let g:x = 0z
echo g:x
let g:
"---
let b:x = 0z
let b:
"---
let v = 0z
let v
unlet v
let v
"---
let {'a'} = 0z
echo a
"---
let l = [0z, 0z]
let l
"---
let d = {'k': 0z}
let d
"---
function! F(b)
 echo a:b len(a:b)
 return a:b
endfunction
echo F(0z)
"---
function! F(...)
 echo a:000
endfunction
call F(0z, 0z)
"---
function! F(b)
 call add(a:b, 1)
endfunction
let x = 0z
call F(x)
echo x
"---
function! F(b)
 let a:b = 0z01
endfunction
call F(0z)
"---
function! F(b)
 let a:b[0] = 1
endfunction
call F(0z)
"---
let F = {b -> len(b)}
echo F(0z)
"---
echo function('len', [0z])()
"---
echo funcref('len', [0z])()
"---
echo string(function('len', [0z]))
"---
try | throw 0z | catch | echo v:exception | endtry
"---
try | let x = 0z[9] | catch | echo v:exception | endtry
"---
echo sort([0z, 0z])
"---
echo sort([0z, 0z01])
"---
echo uniq([0z, 0z])
"---
echo index([0z], 0z)
"---
echo count([0z, 0z], 0z)
"---
echo [0z] + [0z]
"---
echo [0z] . 'a'
"---
echo {'a': 0z}->keys()
"---
echo {'a': 0z}.a
"---
echo has_key({'a': 0z}, 'a')
"---
echo {'a': 0z}['a'][0]
"---
echo min([0z])
"---
echo max([0z, 0z])
"---
echo trim(0z)
"---
echo tolower(0z)
"---
echo nr2char(0z)
"---
echo char2nr(0z)
"---
echo range(0z)
"---
echo repeat('a', 0z)
"---
echo repeat(0z, 0z)
"---
echo strpart(0z, 0)
"---
echo substitute(0z, 'a', 'b', '')
"---
echo getbufline(0z, 1)
"---
echo bufnr(0z)
"---
echo winnr(0z)
"---
echo line(0z)
"---
echo col(0z)
"---
echo mode(0z)
"---
echo exists('0z')
"---
echo expand(0z)
"---
echo fnamemodify(0z, ':p')
"---
echo getreg(0z)
"---
echo feedkeys(0z)
"---
echo cursor(0z)
"---
echo cursor(1, 0z)
"---
echo setpos('.', 0z)
"---
echo setpos('.', [0z])
"---
echo winrestview(0z)
"---
echo winrestview({'lnum': 0z})
"---
echo cursor([1, 1, 0z])
"---
echo len(0z00) empty(0z00) string(0z00) type(0z00)
"---
echo copy(0z00) deepcopy(0z00) 0z00 is copy(0z00)
"---
echo reverse(copy(0z00))
"---
let b = 0z00
echo reverse(b) b
"---
echo items(0z00)
"---
echo blob2list(0z00)
"---
echo list2blob(blob2list(0z00))
"---
echo repeat(0z00, 0) repeat(0z00, 1) repeat(0z00, 3) repeat(0z00, -1)
"---
echo map(copy(0z00), 'v:val + 1')
"---
echo mapnew(0z00, 'v:val + v:key')
"---
echo filter(copy(0z00), 'v:val > 0')
"---
echo filter(copy(0z00), 'v:key % 2')
"---
let g:r = []
call foreach(0z00, 'call add(g:r, [v:key, v:val])')
echo g:r
"---
echo map(copy(0z00), '"a"')
"---
echo map(copy(0z00), '[1]')
"---
echo map(copy(0z00), 'v:true')
"---
echo map(copy(0z00), '300')
"---
echo map(copy(0z00), 'v:val == 1')
"---
echo filter(copy(0z00), 'v:val')
"---
echo filter(copy(0z00), '[]')
"---
echo filter(copy(0z00), '"a"')
"---
echo map(0z00, {k, v -> v * 2})
"---
echo map(0z00, {k, v -> k})
"---
echo map(0z00, 'nosuch')
"---
echo filter(0z00, 0)
"---
echo filter(0z00, 1)
"---
let b = 0z00
lockvar b
call filter(b, 1)
echo b
"---
let b = 0z00
lockvar b
call map(b, 'v:val')
echo b
"---
let b = 0z00
call map(b, 'add(b, 1)')
echo b
"---
let b = 0z00
call filter(b, 'remove(b, 0)')
echo b
"---
let b = 0z00
lockvar b
echo islocked('b') add(b, 1) b
"---
let b = 0z00
lockvar b
call insert(b, 1)
"---
let b = 0z00
lockvar b
call remove(b, 0)
"---
let b = 0z00
lockvar b
echo reverse(b)
"---
let b = 0z00
lockvar b
let b[0] = 1
"---
let b = 0z00
lockvar b
let b += 0z01
"---
let b = 0z00
lockvar b
let b = 0z01
echo b
"---
let b = 0z00
lockvar 0 b
let b[0] = 1
echo b
"---
let b = 0z00
lockvar 1 b
let b = 0z01
let b[0] = 1
echo b
"---
let b = 0z00
lockvar 2 b
let b[0] = 1
echo b
"---
let b = 0z00
lockvar! b
unlockvar b
let b[0] = 1
echo b
"---
let b = 0z00
let l = [b]
lockvar 3 l
let l[0][0] = 1
"---
let b = 0z00
let l = [b]
lockvar 3 l
echo islocked('l[0]') islocked('b')
"---
const b = 0z00
let b[0] = 1
"---
const b = 0z00
echo b
let b += 0z01
"---
echo reduce(0z00, {a, v -> a + v})
"---
echo reduce(0z00, {a, v -> a + v}, 0)
"---
echo reduce(0z00, {a, v -> add(a, v)}, [])
"---
echo get(0z00, 0) get(0z00, 1) get(0z00, -1) get(0z00, 9) get(0z00, 'a') get(0z00, 9, 5)
"---
echo index(0z00, 1) index(0z00, 0) index(0z00, 255) index(0z00, 1, 1) index(0z00, 0, -1) index(0z00, 0, 9) index(0z00, '1')
"---
echo count(0z00, 1)
"---
echo join(0z00)
"---
echo sort(0z00)
"---
echo uniq(0z00)
"---
echo extend(0z00, 0z00)
"---
echo flatten(0z00)
"---
echo max(0z00) min(0z00)
"---
echo call('len', [0z00])
"---
echo printf('%s', 0z00)
"---
echo printf('%d', 0z00)
"---
echo printf('%x', 0z00)
"---
echo 0z00 . ''
"---
echo str2nr(0z00) str2float(0z00)
"---
echo abs(0z00)
"---
echo float2nr(0z00)
"---
echo escape(0z00, 'a')
"---
echo split(0z00)
"---
echo strlen(0z00)
"---
echo has_key(0z00, 'a')
"---
echo keys(0z00)
"---
echo values(0z00)
"---
echo islocked(0z00)
"---
echo exists(0z00)
"---
echo setline(1, 0z00)
"---
echo append(0, 0z00)
"---
echo setreg('a', 0z00)
"---
echo getline(0z00)
"---
echo 0z00[0]
"---
echo 0z00[0:]
"---
echo 0z00[:0]
"---
echo 0z00[-1:]
"---
echo 0z00->len()->string()
"---
echo 0z00->add(1)
"---
echo 0z00->insert(7)
"---
echo 0z00->insert(7, 1)
"---
echo 0z00->insert(7, 9)
"---
echo 0z00->insert(300)
"---
echo 0z00->insert(-1)
"---
echo 0z00->insert('a')
"---
echo 0z00->insert(1, 'a')
"---
echo 0z00->insert(1, -1)
"---
echo 0z00->remove(0)
"---
echo 0z00->remove(-1)
"---
echo 0z00->remove(9)
"---
echo 0z00->remove(0, 1)
"---
echo 0z00->remove(1, 0)
"---
echo 0z00->remove(0, -1)
"---
echo 0z00->remove(0, 9)
"---
echo 0z00->remove('a')
"---
echo 0z00->add('a')
"---
echo 0z00->add(256)
"---
echo 0z00->add(-1)
"---
echo 0z00->add([])
"---
echo 0z00->add(v:true)
"---
echo 0z00->add(1.5)
"---
let b = 0z00
call add(b, 300)
echo b
"---
let b = 0z00
call add(b, -1)
echo b
"---
let b = 0z00
call add(b, v:true)
echo b
"---
let b = 0z00
call add(b, '12')
echo b
"---
for x in 0z00
 echo x
endfor
"---
for x in 0z00
 let x = 1
endfor
echo 0z00
"---
let b = 0z00
for x in b
 call add(b, 1)
 if len(b) > 12 | break | endif
endfor
echo b
"---
let b = 0z00
for x in b
 call remove(b, 0)
endfor
echo b
"---
for [a, b] in 0z00
 echo a b
endfor
"---
for x in 0z00 | echo x | endfor
"---
echo reverse(0z00)
"---
try | echo 0z00[9] | catch | echo v:exception | endtry
"---
try | call remove(0z00, 9) | catch | echo v:exception | endtry
"---
try | echo 0z01 + 1 | catch | echo v:exception | endtry
"---
echo writefile(0z00, 'bf') readblob('bf') readblob('bf') == 0z00
"---
call writefile(0z00, 'bf', 'a')
call writefile(0z00, 'bf', 'a')
echo readblob('bf')
"---
call writefile(0z00, 'bf', 'b')
echo readblob('bf')
"---
call writefile(0z00, 'bf', 'x')
"---
call writefile(0z00, '')
"---
call writefile(blob2list(0z00), 'bf')
echo readblob('bf')
"---
call writefile(['abc'], 'bf')
echo readblob('bf') readblob('bf', 1) readblob('bf', 1, 1) readblob('bf', -1) readblob('bf', -2, 1) readblob('bf', 9) readblob('bf', -9) readblob('bf', 0, 0) readblob('bf', 0, -1) readblob('bf', 1, 99) readblob('bf', 'a')
"---
echo readblob('nosuchfile') readblob('.') readblob('')
"---
echo readblob(0z01)
"---
echo readblob()
"---
echo list2blob(0z00)
"---
echo list2blob([1, 2, 3]) list2blob([]) list2blob([256]) list2blob([-1]) list2blob(['a']) list2blob(['12']) list2blob([[]]) list2blob([1.5]) list2blob([v:true]) list2blob([v:null]) list2blob(v:_null_list)
"---
echo blob2list(0z00) blob2list([1]) blob2list('a')
"---
echo blob2list()
"---
echo list2blob()
"---
echo list2blob(1, 2)
"---
echo list2blob({})
"---
echo blob2list(1)
"---
echo mapnew(0z00, 'v:val')
"---
echo mapnew(0z00, '"a"')
"---
echo 0z00 == v:_null_blob 0z00 is v:_null_blob
"---
echo empty(deepcopy(0z00)) string(deepcopy(0z00, 1))
"---
echo [0z00] == [0z00] {'a': 0z00} == {'a': 0z00} [0z00] is [0z00]
"---
let l = [0z00]
let m = copy(l)
call add(m[0], 9)
echo l m
"---
let l = [0z00]
let m = deepcopy(l)
call add(m[0], 9)
echo l m
"---
let d = {'a': 0z00}
let e = copy(d)
call add(e.a, 7)
echo d e
"---
echo 0z00->copy()->len()
"---
echo 0z0102->len() 0z0102->get(1)
"---
echo get(0z00, 0, 'x')
"---
echo get(0z00, 'a', 'x')
"---
echo get(0z00, 5, 'x')
"---
echo get(0z00, [], 'x')
"---
echo get(0z00)
"---
echo get(0z00, 1, 2, 3)
"---
echo type(0z00) == v:t_blob
"---
echo (type(0z00) == 10)
"---
echo 0z00 ?? 'x'
"---
echo !0z00
"---
echo 0z00 ? 'y' : 'n'
"---
echo 0z00 && 1
"---
if 0z00 | echo 'true' | else | echo 'false' | endif
"---
while 0z00 | echo 'loop' | break | endwhile
"---
let x = 0z00 ? 1 : 0
echo x
"---
echo 0z00->string()
"---
echo string(0z00) . 'x'
"---
echo [string(0z00)]
"---
echo '' . string(0z00)
"---
echo len(string(0z00))
"---
echo eval(string(0z00)) == 0z00
"---
echo execute('echo 0z00')
"---
echomsg 0z00
"---
echon 0z00
"---
echo 0z00
"---
let g:x = 0z00
echo g:x
let g:
"---
let b:x = 0z00
let b:
"---
let v = 0z00
let v
unlet v
let v
"---
let {'a'} = 0z00
echo a
"---
let l = [0z00, 0z00]
let l
"---
let d = {'k': 0z00}
let d
"---
function! F(b)
 echo a:b len(a:b)
 return a:b
endfunction
echo F(0z00)
"---
function! F(...)
 echo a:000
endfunction
call F(0z00, 0z00)
"---
function! F(b)
 call add(a:b, 1)
endfunction
let x = 0z00
call F(x)
echo x
"---
function! F(b)
 let a:b = 0z01
endfunction
call F(0z00)
"---
function! F(b)
 let a:b[0] = 1
endfunction
call F(0z00)
"---
let F = {b -> len(b)}
echo F(0z00)
"---
echo function('len', [0z00])()
"---
echo funcref('len', [0z00])()
"---
echo string(function('len', [0z00]))
"---
try | throw 0z00 | catch | echo v:exception | endtry
"---
try | let x = 0z00[9] | catch | echo v:exception | endtry
"---
echo sort([0z00, 0z00])
"---
echo sort([0z00, 0z01])
"---
echo uniq([0z00, 0z00])
"---
echo index([0z00], 0z00)
"---
echo count([0z00, 0z00], 0z00)
"---
echo [0z00] + [0z00]
"---
echo [0z00] . 'a'
"---
echo {'a': 0z00}->keys()
"---
echo {'a': 0z00}.a
"---
echo has_key({'a': 0z00}, 'a')
"---
echo {'a': 0z00}['a'][0]
"---
echo min([0z00])
"---
echo max([0z00, 0z00])
"---
echo trim(0z00)
"---
echo tolower(0z00)
"---
echo nr2char(0z00)
"---
echo char2nr(0z00)
"---
echo range(0z00)
"---
echo repeat('a', 0z00)
"---
echo repeat(0z00, 0z00)
"---
echo strpart(0z00, 0)
"---
echo substitute(0z00, 'a', 'b', '')
"---
echo getbufline(0z00, 1)
"---
echo bufnr(0z00)
"---
echo winnr(0z00)
"---
echo line(0z00)
"---
echo col(0z00)
"---
echo mode(0z00)
"---
echo exists('0z00')
"---
echo expand(0z00)
"---
echo fnamemodify(0z00, ':p')
"---
echo getreg(0z00)
"---
echo feedkeys(0z00)
"---
echo cursor(0z00)
"---
echo cursor(1, 0z00)
"---
echo setpos('.', 0z00)
"---
echo setpos('.', [0z00])
"---
echo winrestview(0z00)
"---
echo winrestview({'lnum': 0z00})
"---
echo cursor([1, 1, 0z00])
"---
echo len(0z0102030405) empty(0z0102030405) string(0z0102030405) type(0z0102030405)
"---
echo copy(0z0102030405) deepcopy(0z0102030405) 0z0102030405 is copy(0z0102030405)
"---
echo reverse(copy(0z0102030405))
"---
let b = 0z0102030405
echo reverse(b) b
"---
echo items(0z0102030405)
"---
echo blob2list(0z0102030405)
"---
echo list2blob(blob2list(0z0102030405))
"---
echo repeat(0z0102030405, 0) repeat(0z0102030405, 1) repeat(0z0102030405, 3) repeat(0z0102030405, -1)
"---
echo map(copy(0z0102030405), 'v:val + 1')
"---
echo mapnew(0z0102030405, 'v:val + v:key')
"---
echo filter(copy(0z0102030405), 'v:val > 0')
"---
echo filter(copy(0z0102030405), 'v:key % 2')
"---
let g:r = []
call foreach(0z0102030405, 'call add(g:r, [v:key, v:val])')
echo g:r
"---
echo map(copy(0z0102030405), '"a"')
"---
echo map(copy(0z0102030405), '[1]')
"---
echo map(copy(0z0102030405), 'v:true')
"---
echo map(copy(0z0102030405), '300')
"---
echo map(copy(0z0102030405), 'v:val == 1')
"---
echo filter(copy(0z0102030405), 'v:val')
"---
echo filter(copy(0z0102030405), '[]')
"---
echo filter(copy(0z0102030405), '"a"')
"---
echo map(0z0102030405, {k, v -> v * 2})
"---
echo map(0z0102030405, {k, v -> k})
"---
echo map(0z0102030405, 'nosuch')
"---
echo filter(0z0102030405, 0)
"---
echo filter(0z0102030405, 1)
"---
let b = 0z0102030405
lockvar b
call filter(b, 1)
echo b
"---
let b = 0z0102030405
lockvar b
call map(b, 'v:val')
echo b
"---
let b = 0z0102030405
call map(b, 'add(b, 1)')
echo b
"---
let b = 0z0102030405
call filter(b, 'remove(b, 0)')
echo b
"---
let b = 0z0102030405
lockvar b
echo islocked('b') add(b, 1) b
"---
let b = 0z0102030405
lockvar b
call insert(b, 1)
"---
let b = 0z0102030405
lockvar b
call remove(b, 0)
"---
let b = 0z0102030405
lockvar b
echo reverse(b)
"---
let b = 0z0102030405
lockvar b
let b[0] = 1
"---
let b = 0z0102030405
lockvar b
let b += 0z01
"---
let b = 0z0102030405
lockvar b
let b = 0z01
echo b
"---
let b = 0z0102030405
lockvar 0 b
let b[0] = 1
echo b
"---
let b = 0z0102030405
lockvar 1 b
let b = 0z01
let b[0] = 1
echo b
"---
let b = 0z0102030405
lockvar 2 b
let b[0] = 1
echo b
"---
let b = 0z0102030405
lockvar! b
unlockvar b
let b[0] = 1
echo b
"---
let b = 0z0102030405
let l = [b]
lockvar 3 l
let l[0][0] = 1
"---
let b = 0z0102030405
let l = [b]
lockvar 3 l
echo islocked('l[0]') islocked('b')
"---
const b = 0z0102030405
let b[0] = 1
"---
const b = 0z0102030405
echo b
let b += 0z01
"---
echo reduce(0z0102030405, {a, v -> a + v})
"---
echo reduce(0z0102030405, {a, v -> a + v}, 0)
"---
echo reduce(0z0102030405, {a, v -> add(a, v)}, [])
"---
echo get(0z0102030405, 0) get(0z0102030405, 1) get(0z0102030405, -1) get(0z0102030405, 9) get(0z0102030405, 'a') get(0z0102030405, 9, 5)
"---
echo index(0z0102030405, 1) index(0z0102030405, 0) index(0z0102030405, 255) index(0z0102030405, 1, 1) index(0z0102030405, 0, -1) index(0z0102030405, 0, 9) index(0z0102030405, '1')
"---
echo count(0z0102030405, 1)
"---
echo join(0z0102030405)
"---
echo sort(0z0102030405)
"---
echo uniq(0z0102030405)
"---
echo extend(0z0102030405, 0z0102030405)
"---
echo flatten(0z0102030405)
"---
echo max(0z0102030405) min(0z0102030405)
"---
echo call('len', [0z0102030405])
"---
echo printf('%s', 0z0102030405)
"---
echo printf('%d', 0z0102030405)
"---
echo printf('%x', 0z0102030405)
"---
echo 0z0102030405 . ''
"---
echo str2nr(0z0102030405) str2float(0z0102030405)
"---
echo abs(0z0102030405)
"---
echo float2nr(0z0102030405)
"---
echo escape(0z0102030405, 'a')
"---
echo split(0z0102030405)
"---
echo strlen(0z0102030405)
"---
echo has_key(0z0102030405, 'a')
"---
echo keys(0z0102030405)
"---
echo values(0z0102030405)
"---
echo islocked(0z0102030405)
"---
echo exists(0z0102030405)
"---
echo setline(1, 0z0102030405)
"---
echo append(0, 0z0102030405)
"---
echo setreg('a', 0z0102030405)
"---
echo getline(0z0102030405)
"---
echo 0z0102030405[0]
"---
echo 0z0102030405[0:]
"---
echo 0z0102030405[:0]
"---
echo 0z0102030405[-1:]
"---
echo 0z0102030405->len()->string()
"---
echo 0z0102030405->add(1)
"---
echo 0z0102030405->insert(7)
"---
echo 0z0102030405->insert(7, 1)
"---
echo 0z0102030405->insert(7, 9)
"---
echo 0z0102030405->insert(300)
"---
echo 0z0102030405->insert(-1)
"---
echo 0z0102030405->insert('a')
"---
echo 0z0102030405->insert(1, 'a')
"---
echo 0z0102030405->insert(1, -1)
"---
echo 0z0102030405->remove(0)
"---
echo 0z0102030405->remove(-1)
"---
echo 0z0102030405->remove(9)
"---
echo 0z0102030405->remove(0, 1)
"---
echo 0z0102030405->remove(1, 0)
"---
echo 0z0102030405->remove(0, -1)
"---
echo 0z0102030405->remove(0, 9)
"---
echo 0z0102030405->remove('a')
"---
echo 0z0102030405->add('a')
"---
echo 0z0102030405->add(256)
"---
echo 0z0102030405->add(-1)
"---
echo 0z0102030405->add([])
"---
echo 0z0102030405->add(v:true)
"---
echo 0z0102030405->add(1.5)
"---
let b = 0z0102030405
call add(b, 300)
echo b
"---
let b = 0z0102030405
call add(b, -1)
echo b
"---
let b = 0z0102030405
call add(b, v:true)
echo b
"---
let b = 0z0102030405
call add(b, '12')
echo b
"---
for x in 0z0102030405
 echo x
endfor
"---
for x in 0z0102030405
 let x = 1
endfor
echo 0z0102030405
"---
let b = 0z0102030405
for x in b
 call add(b, 1)
 if len(b) > 12 | break | endif
endfor
echo b
"---
let b = 0z0102030405
for x in b
 call remove(b, 0)
endfor
echo b
"---
for [a, b] in 0z0102030405
 echo a b
endfor
"---
for x in 0z0102030405 | echo x | endfor
"---
echo reverse(0z0102030405)
"---
try | echo 0z0102030405[9] | catch | echo v:exception | endtry
"---
try | call remove(0z0102030405, 9) | catch | echo v:exception | endtry
"---
try | echo 0z01 + 1 | catch | echo v:exception | endtry
"---
echo writefile(0z0102030405, 'bf') readblob('bf') readblob('bf') == 0z0102030405
"---
call writefile(0z0102030405, 'bf', 'a')
call writefile(0z0102030405, 'bf', 'a')
echo readblob('bf')
"---
call writefile(0z0102030405, 'bf', 'b')
echo readblob('bf')
"---
call writefile(0z0102030405, 'bf', 'x')
"---
call writefile(0z0102030405, '')
"---
call writefile(blob2list(0z0102030405), 'bf')
echo readblob('bf')
"---
call writefile(['abc'], 'bf')
echo readblob('bf') readblob('bf', 1) readblob('bf', 1, 1) readblob('bf', -1) readblob('bf', -2, 1) readblob('bf', 9) readblob('bf', -9) readblob('bf', 0, 0) readblob('bf', 0, -1) readblob('bf', 1, 99) readblob('bf', 'a')
"---
echo readblob('nosuchfile') readblob('.') readblob('')
"---
echo readblob(0z01)
"---
echo readblob()
"---
echo list2blob(0z0102030405)
"---
echo list2blob([1, 2, 3]) list2blob([]) list2blob([256]) list2blob([-1]) list2blob(['a']) list2blob(['12']) list2blob([[]]) list2blob([1.5]) list2blob([v:true]) list2blob([v:null]) list2blob(v:_null_list)
"---
echo blob2list(0z0102030405) blob2list([1]) blob2list('a')
"---
echo blob2list()
"---
echo list2blob()
"---
echo list2blob(1, 2)
"---
echo list2blob({})
"---
echo blob2list(1)
"---
echo mapnew(0z0102030405, 'v:val')
"---
echo mapnew(0z0102030405, '"a"')
"---
echo 0z0102030405 == v:_null_blob 0z0102030405 is v:_null_blob
"---
echo empty(deepcopy(0z0102030405)) string(deepcopy(0z0102030405, 1))
"---
echo [0z0102030405] == [0z0102030405] {'a': 0z0102030405} == {'a': 0z0102030405} [0z0102030405] is [0z0102030405]
"---
let l = [0z0102030405]
let m = copy(l)
call add(m[0], 9)
echo l m
"---
let l = [0z0102030405]
let m = deepcopy(l)
call add(m[0], 9)
echo l m
"---
let d = {'a': 0z0102030405}
let e = copy(d)
call add(e.a, 7)
echo d e
"---
echo 0z0102030405->copy()->len()
"---
echo 0z0102->len() 0z0102->get(1)
"---
echo get(0z0102030405, 0, 'x')
"---
echo get(0z0102030405, 'a', 'x')
"---
echo get(0z0102030405, 5, 'x')
"---
echo get(0z0102030405, [], 'x')
"---
echo get(0z0102030405)
"---
echo get(0z0102030405, 1, 2, 3)
"---
echo type(0z0102030405) == v:t_blob
"---
echo (type(0z0102030405) == 10)
"---
echo 0z0102030405 ?? 'x'
"---
echo !0z0102030405
"---
echo 0z0102030405 ? 'y' : 'n'
"---
echo 0z0102030405 && 1
"---
if 0z0102030405 | echo 'true' | else | echo 'false' | endif
"---
while 0z0102030405 | echo 'loop' | break | endwhile
"---
let x = 0z0102030405 ? 1 : 0
echo x
"---
echo 0z0102030405->string()
"---
echo string(0z0102030405) . 'x'
"---
echo [string(0z0102030405)]
"---
echo '' . string(0z0102030405)
"---
echo len(string(0z0102030405))
"---
echo eval(string(0z0102030405)) == 0z0102030405
"---
echo execute('echo 0z0102030405')
"---
echomsg 0z0102030405
"---
echon 0z0102030405
"---
echo 0z0102030405
"---
let g:x = 0z0102030405
echo g:x
let g:
"---
let b:x = 0z0102030405
let b:
"---
let v = 0z0102030405
let v
unlet v
let v
"---
let {'a'} = 0z0102030405
echo a
"---
let l = [0z0102030405, 0z0102030405]
let l
"---
let d = {'k': 0z0102030405}
let d
"---
function! F(b)
 echo a:b len(a:b)
 return a:b
endfunction
echo F(0z0102030405)
"---
function! F(...)
 echo a:000
endfunction
call F(0z0102030405, 0z0102030405)
"---
function! F(b)
 call add(a:b, 1)
endfunction
let x = 0z0102030405
call F(x)
echo x
"---
function! F(b)
 let a:b = 0z01
endfunction
call F(0z0102030405)
"---
function! F(b)
 let a:b[0] = 1
endfunction
call F(0z0102030405)
"---
let F = {b -> len(b)}
echo F(0z0102030405)
"---
echo function('len', [0z0102030405])()
"---
echo funcref('len', [0z0102030405])()
"---
echo string(function('len', [0z0102030405]))
"---
try | throw 0z0102030405 | catch | echo v:exception | endtry
"---
try | let x = 0z0102030405[9] | catch | echo v:exception | endtry
"---
echo sort([0z0102030405, 0z0102030405])
"---
echo sort([0z0102030405, 0z01])
"---
echo uniq([0z0102030405, 0z0102030405])
"---
echo index([0z0102030405], 0z0102030405)
"---
echo count([0z0102030405, 0z0102030405], 0z0102030405)
"---
echo [0z0102030405] + [0z0102030405]
"---
echo [0z0102030405] . 'a'
"---
echo {'a': 0z0102030405}->keys()
"---
echo {'a': 0z0102030405}.a
"---
echo has_key({'a': 0z0102030405}, 'a')
"---
echo {'a': 0z0102030405}['a'][0]
"---
echo min([0z0102030405])
"---
echo max([0z0102030405, 0z0102030405])
"---
echo trim(0z0102030405)
"---
echo tolower(0z0102030405)
"---
echo nr2char(0z0102030405)
"---
echo char2nr(0z0102030405)
"---
echo range(0z0102030405)
"---
echo repeat('a', 0z0102030405)
"---
echo repeat(0z0102030405, 0z0102030405)
"---
echo strpart(0z0102030405, 0)
"---
echo substitute(0z0102030405, 'a', 'b', '')
"---
echo getbufline(0z0102030405, 1)
"---
echo bufnr(0z0102030405)
"---
echo winnr(0z0102030405)
"---
echo line(0z0102030405)
"---
echo col(0z0102030405)
"---
echo mode(0z0102030405)
"---
echo exists('0z0102030405')
"---
echo expand(0z0102030405)
"---
echo fnamemodify(0z0102030405, ':p')
"---
echo getreg(0z0102030405)
"---
echo feedkeys(0z0102030405)
"---
echo cursor(0z0102030405)
"---
echo cursor(1, 0z0102030405)
"---
echo setpos('.', 0z0102030405)
"---
echo setpos('.', [0z0102030405])
"---
echo winrestview(0z0102030405)
"---
echo winrestview({'lnum': 0z0102030405})
"---
echo cursor([1, 1, 0z0102030405])
"---
echo len(v:_null_blob) empty(v:_null_blob) string(v:_null_blob) type(v:_null_blob)
"---
echo copy(v:_null_blob) deepcopy(v:_null_blob) v:_null_blob is copy(v:_null_blob)
"---
echo reverse(copy(v:_null_blob))
"---
let b = v:_null_blob
echo reverse(b) b
"---
echo items(v:_null_blob)
"---
echo blob2list(v:_null_blob)
"---
echo list2blob(blob2list(v:_null_blob))
"---
echo repeat(v:_null_blob, 0) repeat(v:_null_blob, 1) repeat(v:_null_blob, 3) repeat(v:_null_blob, -1)
"---
echo map(copy(v:_null_blob), 'v:val + 1')
"---
echo mapnew(v:_null_blob, 'v:val + v:key')
"---
echo filter(copy(v:_null_blob), 'v:val > 0')
"---
echo filter(copy(v:_null_blob), 'v:key % 2')
"---
let g:r = []
call foreach(v:_null_blob, 'call add(g:r, [v:key, v:val])')
echo g:r
"---
echo map(copy(v:_null_blob), '"a"')
"---
echo map(copy(v:_null_blob), '[1]')
"---
echo map(copy(v:_null_blob), 'v:true')
"---
echo map(copy(v:_null_blob), '300')
"---
echo map(copy(v:_null_blob), 'v:val == 1')
"---
echo filter(copy(v:_null_blob), 'v:val')
"---
echo filter(copy(v:_null_blob), '[]')
"---
echo filter(copy(v:_null_blob), '"a"')
"---
echo map(v:_null_blob, {k, v -> v * 2})
"---
echo map(v:_null_blob, {k, v -> k})
"---
echo map(v:_null_blob, 'nosuch')
"---
echo filter(v:_null_blob, 0)
"---
echo filter(v:_null_blob, 1)
"---
let b = v:_null_blob
lockvar b
call filter(b, 1)
echo b
"---
let b = v:_null_blob
lockvar b
call map(b, 'v:val')
echo b
"---
let b = v:_null_blob
call map(b, 'add(b, 1)')
echo b
"---
let b = v:_null_blob
call filter(b, 'remove(b, 0)')
echo b
"---
let b = v:_null_blob
lockvar b
echo islocked('b') add(b, 1) b
"---
let b = v:_null_blob
lockvar b
call insert(b, 1)
"---
let b = v:_null_blob
lockvar b
call remove(b, 0)
"---
let b = v:_null_blob
lockvar b
echo reverse(b)
"---
let b = v:_null_blob
lockvar b
let b[0] = 1
"---
let b = v:_null_blob
lockvar b
let b += 0z01
"---
let b = v:_null_blob
lockvar b
let b = 0z01
echo b
"---
let b = v:_null_blob
lockvar 0 b
let b[0] = 1
echo b
"---
let b = v:_null_blob
lockvar 1 b
let b = 0z01
let b[0] = 1
echo b
"---
let b = v:_null_blob
lockvar 2 b
let b[0] = 1
echo b
"---
let b = v:_null_blob
lockvar! b
unlockvar b
let b[0] = 1
echo b
"---
let b = v:_null_blob
let l = [b]
lockvar 3 l
let l[0][0] = 1
"---
let b = v:_null_blob
let l = [b]
lockvar 3 l
echo islocked('l[0]') islocked('b')
"---
const b = v:_null_blob
let b[0] = 1
"---
const b = v:_null_blob
echo b
let b += 0z01
"---
echo reduce(v:_null_blob, {a, v -> a + v})
"---
echo reduce(v:_null_blob, {a, v -> a + v}, 0)
"---
echo reduce(v:_null_blob, {a, v -> add(a, v)}, [])
"---
echo get(v:_null_blob, 0) get(v:_null_blob, 1) get(v:_null_blob, -1) get(v:_null_blob, 9) get(v:_null_blob, 'a') get(v:_null_blob, 9, 5)
"---
echo index(v:_null_blob, 1) index(v:_null_blob, 0) index(v:_null_blob, 255) index(v:_null_blob, 1, 1) index(v:_null_blob, 0, -1) index(v:_null_blob, 0, 9) index(v:_null_blob, '1')
"---
echo count(v:_null_blob, 1)
"---
echo join(v:_null_blob)
"---
echo sort(v:_null_blob)
"---
echo uniq(v:_null_blob)
"---
echo extend(v:_null_blob, v:_null_blob)
"---
echo flatten(v:_null_blob)
"---
echo max(v:_null_blob) min(v:_null_blob)
"---
echo call('len', [v:_null_blob])
"---
echo printf('%s', v:_null_blob)
"---
echo printf('%d', v:_null_blob)
"---
echo printf('%x', v:_null_blob)
"---
echo v:_null_blob . ''
"---
echo str2nr(v:_null_blob) str2float(v:_null_blob)
"---
echo abs(v:_null_blob)
"---
echo float2nr(v:_null_blob)
"---
echo escape(v:_null_blob, 'a')
"---
echo split(v:_null_blob)
"---
echo strlen(v:_null_blob)
"---
echo has_key(v:_null_blob, 'a')
"---
echo keys(v:_null_blob)
"---
echo values(v:_null_blob)
"---
echo islocked(v:_null_blob)
"---
echo exists(v:_null_blob)
"---
echo setline(1, v:_null_blob)
"---
echo append(0, v:_null_blob)
"---
echo setreg('a', v:_null_blob)
"---
echo getline(v:_null_blob)
"---
echo v:_null_blob[0]
"---
echo v:_null_blob[0:]
"---
echo v:_null_blob[:0]
"---
echo v:_null_blob[-1:]
"---
echo v:_null_blob->len()->string()
"---
echo v:_null_blob->add(1)
"---
echo v:_null_blob->insert(7)
"---
echo v:_null_blob->insert(7, 1)
"---
echo v:_null_blob->insert(7, 9)
"---
echo v:_null_blob->insert(300)
"---
echo v:_null_blob->insert(-1)
"---
echo v:_null_blob->insert('a')
"---
echo v:_null_blob->insert(1, 'a')
"---
echo v:_null_blob->insert(1, -1)
"---
echo v:_null_blob->remove(0)
"---
echo v:_null_blob->remove(-1)
"---
echo v:_null_blob->remove(9)
"---
echo v:_null_blob->remove(0, 1)
"---
echo v:_null_blob->remove(1, 0)
"---
echo v:_null_blob->remove(0, -1)
"---
echo v:_null_blob->remove(0, 9)
"---
echo v:_null_blob->remove('a')
"---
echo v:_null_blob->add('a')
"---
echo v:_null_blob->add(256)
"---
echo v:_null_blob->add(-1)
"---
echo v:_null_blob->add([])
"---
echo v:_null_blob->add(v:true)
"---
echo v:_null_blob->add(1.5)
"---
let b = v:_null_blob
call add(b, 300)
echo b
"---
let b = v:_null_blob
call add(b, -1)
echo b
"---
let b = v:_null_blob
call add(b, v:true)
echo b
"---
let b = v:_null_blob
call add(b, '12')
echo b
"---
for x in v:_null_blob
 echo x
endfor
"---
for x in v:_null_blob
 let x = 1
endfor
echo v:_null_blob
"---
let b = v:_null_blob
for x in b
 call add(b, 1)
 if len(b) > 12 | break | endif
endfor
echo b
"---
let b = v:_null_blob
for x in b
 call remove(b, 0)
endfor
echo b
"---
for [a, b] in v:_null_blob
 echo a b
endfor
"---
for x in v:_null_blob | echo x | endfor
"---
echo reverse(v:_null_blob)
"---
try | echo v:_null_blob[9] | catch | echo v:exception | endtry
"---
try | call remove(v:_null_blob, 9) | catch | echo v:exception | endtry
"---
try | echo 0z01 + 1 | catch | echo v:exception | endtry
"---
echo writefile(v:_null_blob, 'bf') readblob('bf') readblob('bf') == v:_null_blob
"---
call writefile(v:_null_blob, 'bf', 'a')
call writefile(v:_null_blob, 'bf', 'a')
echo readblob('bf')
"---
call writefile(v:_null_blob, 'bf', 'b')
echo readblob('bf')
"---
call writefile(v:_null_blob, 'bf', 'x')
"---
call writefile(v:_null_blob, '')
"---
call writefile(blob2list(v:_null_blob), 'bf')
echo readblob('bf')
"---
call writefile(['abc'], 'bf')
echo readblob('bf') readblob('bf', 1) readblob('bf', 1, 1) readblob('bf', -1) readblob('bf', -2, 1) readblob('bf', 9) readblob('bf', -9) readblob('bf', 0, 0) readblob('bf', 0, -1) readblob('bf', 1, 99) readblob('bf', 'a')
"---
echo readblob('nosuchfile') readblob('.') readblob('')
"---
echo readblob(0z01)
"---
echo readblob()
"---
echo list2blob(v:_null_blob)
"---
echo list2blob([1, 2, 3]) list2blob([]) list2blob([256]) list2blob([-1]) list2blob(['a']) list2blob(['12']) list2blob([[]]) list2blob([1.5]) list2blob([v:true]) list2blob([v:null]) list2blob(v:_null_list)
"---
echo blob2list(v:_null_blob) blob2list([1]) blob2list('a')
"---
echo blob2list()
"---
echo list2blob()
"---
echo list2blob(1, 2)
"---
echo list2blob({})
"---
echo blob2list(1)
"---
echo mapnew(v:_null_blob, 'v:val')
"---
echo mapnew(v:_null_blob, '"a"')
"---
echo v:_null_blob == v:_null_blob v:_null_blob is v:_null_blob
"---
echo empty(deepcopy(v:_null_blob)) string(deepcopy(v:_null_blob, 1))
"---
echo [v:_null_blob] == [v:_null_blob] {'a': v:_null_blob} == {'a': v:_null_blob} [v:_null_blob] is [v:_null_blob]
"---
let l = [v:_null_blob]
let m = copy(l)
call add(m[0], 9)
echo l m
"---
let l = [v:_null_blob]
let m = deepcopy(l)
call add(m[0], 9)
echo l m
"---
let d = {'a': v:_null_blob}
let e = copy(d)
call add(e.a, 7)
echo d e
"---
echo v:_null_blob->copy()->len()
"---
echo 0z0102->len() 0z0102->get(1)
"---
echo get(v:_null_blob, 0, 'x')
"---
echo get(v:_null_blob, 'a', 'x')
"---
echo get(v:_null_blob, 5, 'x')
"---
echo get(v:_null_blob, [], 'x')
"---
echo get(v:_null_blob)
"---
echo get(v:_null_blob, 1, 2, 3)
"---
echo type(v:_null_blob) == v:t_blob
"---
echo (type(v:_null_blob) == 10)
"---
echo v:_null_blob ?? 'x'
"---
echo !v:_null_blob
"---
echo v:_null_blob ? 'y' : 'n'
"---
echo v:_null_blob && 1
"---
if v:_null_blob | echo 'true' | else | echo 'false' | endif
"---
while v:_null_blob | echo 'loop' | break | endwhile
"---
let x = v:_null_blob ? 1 : 0
echo x
"---
echo v:_null_blob->string()
"---
echo string(v:_null_blob) . 'x'
"---
echo [string(v:_null_blob)]
"---
echo '' . string(v:_null_blob)
"---
echo len(string(v:_null_blob))
"---
echo eval(string(v:_null_blob)) == v:_null_blob
"---
echo execute('echo v:_null_blob')
"---
echomsg v:_null_blob
"---
echon v:_null_blob
"---
echo v:_null_blob
"---
let g:x = v:_null_blob
echo g:x
let g:
"---
let b:x = v:_null_blob
let b:
"---
let v = v:_null_blob
let v
unlet v
let v
"---
let {'a'} = v:_null_blob
echo a
"---
let l = [v:_null_blob, v:_null_blob]
let l
"---
let d = {'k': v:_null_blob}
let d
"---
function! F(b)
 echo a:b len(a:b)
 return a:b
endfunction
echo F(v:_null_blob)
"---
function! F(...)
 echo a:000
endfunction
call F(v:_null_blob, v:_null_blob)
"---
function! F(b)
 call add(a:b, 1)
endfunction
let x = v:_null_blob
call F(x)
echo x
"---
function! F(b)
 let a:b = 0z01
endfunction
call F(v:_null_blob)
"---
function! F(b)
 let a:b[0] = 1
endfunction
call F(v:_null_blob)
"---
let F = {b -> len(b)}
echo F(v:_null_blob)
"---
echo function('len', [v:_null_blob])()
"---
echo funcref('len', [v:_null_blob])()
"---
echo string(function('len', [v:_null_blob]))
"---
try | throw v:_null_blob | catch | echo v:exception | endtry
"---
try | let x = v:_null_blob[9] | catch | echo v:exception | endtry
"---
echo sort([v:_null_blob, v:_null_blob])
"---
echo sort([v:_null_blob, 0z01])
"---
echo uniq([v:_null_blob, v:_null_blob])
"---
echo index([v:_null_blob], v:_null_blob)
"---
echo count([v:_null_blob, v:_null_blob], v:_null_blob)
"---
echo [v:_null_blob] + [v:_null_blob]
"---
echo [v:_null_blob] . 'a'
"---
echo {'a': v:_null_blob}->keys()
"---
echo {'a': v:_null_blob}.a
"---
echo has_key({'a': v:_null_blob}, 'a')
"---
echo {'a': v:_null_blob}['a'][0]
"---
echo min([v:_null_blob])
"---
echo max([v:_null_blob, v:_null_blob])
"---
echo trim(v:_null_blob)
"---
echo tolower(v:_null_blob)
"---
echo nr2char(v:_null_blob)
"---
echo char2nr(v:_null_blob)
"---
echo range(v:_null_blob)
"---
echo repeat('a', v:_null_blob)
"---
echo repeat(v:_null_blob, v:_null_blob)
"---
echo strpart(v:_null_blob, 0)
"---
echo substitute(v:_null_blob, 'a', 'b', '')
"---
echo getbufline(v:_null_blob, 1)
"---
echo bufnr(v:_null_blob)
"---
echo winnr(v:_null_blob)
"---
echo line(v:_null_blob)
"---
echo col(v:_null_blob)
"---
echo mode(v:_null_blob)
"---
echo exists('v:_null_blob')
"---
echo expand(v:_null_blob)
"---
echo fnamemodify(v:_null_blob, ':p')
"---
echo getreg(v:_null_blob)
"---
echo feedkeys(v:_null_blob)
"---
echo cursor(v:_null_blob)
"---
echo cursor(1, v:_null_blob)
"---
echo setpos('.', v:_null_blob)
"---
echo setpos('.', [v:_null_blob])
"---
echo winrestview(v:_null_blob)
"---
echo winrestview({'lnum': v:_null_blob})
"---
echo cursor([1, 1, v:_null_blob])
"---
echo len(0zFF.00) empty(0zFF.00) string(0zFF.00) type(0zFF.00)
"---
echo copy(0zFF.00) deepcopy(0zFF.00) 0zFF.00 is copy(0zFF.00)
"---
echo reverse(copy(0zFF.00))
"---
let b = 0zFF.00
echo reverse(b) b
"---
echo items(0zFF.00)
"---
echo blob2list(0zFF.00)
"---
echo list2blob(blob2list(0zFF.00))
"---
echo repeat(0zFF.00, 0) repeat(0zFF.00, 1) repeat(0zFF.00, 3) repeat(0zFF.00, -1)
"---
echo map(copy(0zFF.00), 'v:val + 1')
"---
echo mapnew(0zFF.00, 'v:val + v:key')
"---
echo filter(copy(0zFF.00), 'v:val > 0')
"---
echo filter(copy(0zFF.00), 'v:key % 2')
"---
let g:r = []
call foreach(0zFF.00, 'call add(g:r, [v:key, v:val])')
echo g:r
"---
echo map(copy(0zFF.00), '"a"')
"---
echo map(copy(0zFF.00), '[1]')
"---
echo map(copy(0zFF.00), 'v:true')
"---
echo map(copy(0zFF.00), '300')
"---
echo map(copy(0zFF.00), 'v:val == 1')
"---
echo filter(copy(0zFF.00), 'v:val')
"---
echo filter(copy(0zFF.00), '[]')
"---
echo filter(copy(0zFF.00), '"a"')
"---
echo map(0zFF.00, {k, v -> v * 2})
"---
echo map(0zFF.00, {k, v -> k})
"---
echo map(0zFF.00, 'nosuch')
"---
echo filter(0zFF.00, 0)
"---
echo filter(0zFF.00, 1)
"---
let b = 0zFF.00
lockvar b
call filter(b, 1)
echo b
"---
let b = 0zFF.00
lockvar b
call map(b, 'v:val')
echo b
"---
let b = 0zFF.00
call map(b, 'add(b, 1)')
echo b
"---
let b = 0zFF.00
call filter(b, 'remove(b, 0)')
echo b
"---
let b = 0zFF.00
lockvar b
echo islocked('b') add(b, 1) b
"---
let b = 0zFF.00
lockvar b
call insert(b, 1)
"---
let b = 0zFF.00
lockvar b
call remove(b, 0)
"---
let b = 0zFF.00
lockvar b
echo reverse(b)
"---
let b = 0zFF.00
lockvar b
let b[0] = 1
"---
let b = 0zFF.00
lockvar b
let b += 0z01
"---
let b = 0zFF.00
lockvar b
let b = 0z01
echo b
"---
let b = 0zFF.00
lockvar 0 b
let b[0] = 1
echo b
"---
let b = 0zFF.00
lockvar 1 b
let b = 0z01
let b[0] = 1
echo b
"---
let b = 0zFF.00
lockvar 2 b
let b[0] = 1
echo b
"---
let b = 0zFF.00
lockvar! b
unlockvar b
let b[0] = 1
echo b
"---
let b = 0zFF.00
let l = [b]
lockvar 3 l
let l[0][0] = 1
"---
let b = 0zFF.00
let l = [b]
lockvar 3 l
echo islocked('l[0]') islocked('b')
"---
const b = 0zFF.00
let b[0] = 1
"---
const b = 0zFF.00
echo b
let b += 0z01
"---
echo reduce(0zFF.00, {a, v -> a + v})
"---
echo reduce(0zFF.00, {a, v -> a + v}, 0)
"---
echo reduce(0zFF.00, {a, v -> add(a, v)}, [])
"---
echo get(0zFF.00, 0) get(0zFF.00, 1) get(0zFF.00, -1) get(0zFF.00, 9) get(0zFF.00, 'a') get(0zFF.00, 9, 5)
"---
echo index(0zFF.00, 1) index(0zFF.00, 0) index(0zFF.00, 255) index(0zFF.00, 1, 1) index(0zFF.00, 0, -1) index(0zFF.00, 0, 9) index(0zFF.00, '1')
"---
echo count(0zFF.00, 1)
"---
echo join(0zFF.00)
"---
echo sort(0zFF.00)
"---
echo uniq(0zFF.00)
"---
echo extend(0zFF.00, 0zFF.00)
"---
echo flatten(0zFF.00)
"---
echo max(0zFF.00) min(0zFF.00)
"---
echo call('len', [0zFF.00])
"---
echo printf('%s', 0zFF.00)
"---
echo printf('%d', 0zFF.00)
"---
echo printf('%x', 0zFF.00)
"---
echo 0zFF.00 . ''
"---
echo str2nr(0zFF.00) str2float(0zFF.00)
"---
echo abs(0zFF.00)
"---
echo float2nr(0zFF.00)
"---
echo escape(0zFF.00, 'a')
"---
echo split(0zFF.00)
"---
echo strlen(0zFF.00)
"---
echo has_key(0zFF.00, 'a')
"---
echo keys(0zFF.00)
"---
echo values(0zFF.00)
"---
echo islocked(0zFF.00)
"---
echo exists(0zFF.00)
"---
echo setline(1, 0zFF.00)
"---
echo append(0, 0zFF.00)
"---
echo setreg('a', 0zFF.00)
"---
echo getline(0zFF.00)
"---
echo 0zFF.00[0]
"---
echo 0zFF.00[0:]
"---
echo 0zFF.00[:0]
"---
echo 0zFF.00[-1:]
"---
echo 0zFF.00->len()->string()
"---
echo 0zFF.00->add(1)
"---
echo 0zFF.00->insert(7)
"---
echo 0zFF.00->insert(7, 1)
"---
echo 0zFF.00->insert(7, 9)
"---
echo 0zFF.00->insert(300)
"---
echo 0zFF.00->insert(-1)
"---
echo 0zFF.00->insert('a')
"---
echo 0zFF.00->insert(1, 'a')
"---
echo 0zFF.00->insert(1, -1)
"---
echo 0zFF.00->remove(0)
"---
echo 0zFF.00->remove(-1)
"---
echo 0zFF.00->remove(9)
"---
echo 0zFF.00->remove(0, 1)
"---
echo 0zFF.00->remove(1, 0)
"---
echo 0zFF.00->remove(0, -1)
"---
echo 0zFF.00->remove(0, 9)
"---
echo 0zFF.00->remove('a')
"---
echo 0zFF.00->add('a')
"---
echo 0zFF.00->add(256)
"---
echo 0zFF.00->add(-1)
"---
echo 0zFF.00->add([])
"---
echo 0zFF.00->add(v:true)
"---
echo 0zFF.00->add(1.5)
"---
let b = 0zFF.00
call add(b, 300)
echo b
"---
let b = 0zFF.00
call add(b, -1)
echo b
"---
let b = 0zFF.00
call add(b, v:true)
echo b
"---
let b = 0zFF.00
call add(b, '12')
echo b
"---
for x in 0zFF.00
 echo x
endfor
"---
for x in 0zFF.00
 let x = 1
endfor
echo 0zFF.00
"---
let b = 0zFF.00
for x in b
 call add(b, 1)
 if len(b) > 12 | break | endif
endfor
echo b
"---
let b = 0zFF.00
for x in b
 call remove(b, 0)
endfor
echo b
"---
for [a, b] in 0zFF.00
 echo a b
endfor
"---
for x in 0zFF.00 | echo x | endfor
"---
echo reverse(0zFF.00)
"---
try | echo 0zFF.00[9] | catch | echo v:exception | endtry
"---
try | call remove(0zFF.00, 9) | catch | echo v:exception | endtry
"---
try | echo 0z01 + 1 | catch | echo v:exception | endtry
"---
echo writefile(0zFF.00, 'bf') readblob('bf') readblob('bf') == 0zFF.00
"---
call writefile(0zFF.00, 'bf', 'a')
call writefile(0zFF.00, 'bf', 'a')
echo readblob('bf')
"---
call writefile(0zFF.00, 'bf', 'b')
echo readblob('bf')
"---
call writefile(0zFF.00, 'bf', 'x')
"---
call writefile(0zFF.00, '')
"---
call writefile(blob2list(0zFF.00), 'bf')
echo readblob('bf')
"---
call writefile(['abc'], 'bf')
echo readblob('bf') readblob('bf', 1) readblob('bf', 1, 1) readblob('bf', -1) readblob('bf', -2, 1) readblob('bf', 9) readblob('bf', -9) readblob('bf', 0, 0) readblob('bf', 0, -1) readblob('bf', 1, 99) readblob('bf', 'a')
"---
echo readblob('nosuchfile') readblob('.') readblob('')
"---
echo readblob(0z01)
"---
echo readblob()
"---
echo list2blob(0zFF.00)
"---
echo list2blob([1, 2, 3]) list2blob([]) list2blob([256]) list2blob([-1]) list2blob(['a']) list2blob(['12']) list2blob([[]]) list2blob([1.5]) list2blob([v:true]) list2blob([v:null]) list2blob(v:_null_list)
"---
echo blob2list(0zFF.00) blob2list([1]) blob2list('a')
"---
echo blob2list()
"---
echo list2blob()
"---
echo list2blob(1, 2)
"---
echo list2blob({})
"---
echo blob2list(1)
"---
echo mapnew(0zFF.00, 'v:val')
"---
echo mapnew(0zFF.00, '"a"')
"---
echo 0zFF.00 == v:_null_blob 0zFF.00 is v:_null_blob
"---
echo empty(deepcopy(0zFF.00)) string(deepcopy(0zFF.00, 1))
"---
echo [0zFF.00] == [0zFF.00] {'a': 0zFF.00} == {'a': 0zFF.00} [0zFF.00] is [0zFF.00]
"---
let l = [0zFF.00]
let m = copy(l)
call add(m[0], 9)
echo l m
"---
let l = [0zFF.00]
let m = deepcopy(l)
call add(m[0], 9)
echo l m
"---
let d = {'a': 0zFF.00}
let e = copy(d)
call add(e.a, 7)
echo d e
"---
echo 0zFF.00->copy()->len()
"---
echo 0z0102->len() 0z0102->get(1)
"---
echo get(0zFF.00, 0, 'x')
"---
echo get(0zFF.00, 'a', 'x')
"---
echo get(0zFF.00, 5, 'x')
"---
echo get(0zFF.00, [], 'x')
"---
echo get(0zFF.00)
"---
echo get(0zFF.00, 1, 2, 3)
"---
echo type(0zFF.00) == v:t_blob
"---
echo (type(0zFF.00) == 10)
"---
echo 0zFF.00 ?? 'x'
"---
echo !0zFF.00
"---
echo 0zFF.00 ? 'y' : 'n'
"---
echo 0zFF.00 && 1
"---
if 0zFF.00 | echo 'true' | else | echo 'false' | endif
"---
while 0zFF.00 | echo 'loop' | break | endwhile
"---
let x = 0zFF.00 ? 1 : 0
echo x
"---
echo 0zFF.00->string()
"---
echo string(0zFF.00) . 'x'
"---
echo [string(0zFF.00)]
"---
echo '' . string(0zFF.00)
"---
echo len(string(0zFF.00))
"---
echo eval(string(0zFF.00)) == 0zFF.00
"---
echo execute('echo 0zFF.00')
"---
echomsg 0zFF.00
"---
echon 0zFF.00
"---
echo 0zFF.00
"---
let g:x = 0zFF.00
echo g:x
let g:
"---
let b:x = 0zFF.00
let b:
"---
let v = 0zFF.00
let v
unlet v
let v
"---
let {'a'} = 0zFF.00
echo a
"---
let l = [0zFF.00, 0zFF.00]
let l
"---
let d = {'k': 0zFF.00}
let d
"---
function! F(b)
 echo a:b len(a:b)
 return a:b
endfunction
echo F(0zFF.00)
"---
function! F(...)
 echo a:000
endfunction
call F(0zFF.00, 0zFF.00)
"---
function! F(b)
 call add(a:b, 1)
endfunction
let x = 0zFF.00
call F(x)
echo x
"---
function! F(b)
 let a:b = 0z01
endfunction
call F(0zFF.00)
"---
function! F(b)
 let a:b[0] = 1
endfunction
call F(0zFF.00)
"---
let F = {b -> len(b)}
echo F(0zFF.00)
"---
echo function('len', [0zFF.00])()
"---
echo funcref('len', [0zFF.00])()
"---
echo string(function('len', [0zFF.00]))
"---
try | throw 0zFF.00 | catch | echo v:exception | endtry
"---
try | let x = 0zFF.00[9] | catch | echo v:exception | endtry
"---
echo sort([0zFF.00, 0zFF.00])
"---
echo sort([0zFF.00, 0z01])
"---
echo uniq([0zFF.00, 0zFF.00])
"---
echo index([0zFF.00], 0zFF.00)
"---
echo count([0zFF.00, 0zFF.00], 0zFF.00)
"---
echo [0zFF.00] + [0zFF.00]
"---
echo [0zFF.00] . 'a'
"---
echo {'a': 0zFF.00}->keys()
"---
echo {'a': 0zFF.00}.a
"---
echo has_key({'a': 0zFF.00}, 'a')
"---
echo {'a': 0zFF.00}['a'][0]
"---
echo min([0zFF.00])
"---
echo max([0zFF.00, 0zFF.00])
"---
echo trim(0zFF.00)
"---
echo tolower(0zFF.00)
"---
echo nr2char(0zFF.00)
"---
echo char2nr(0zFF.00)
"---
echo range(0zFF.00)
"---
echo repeat('a', 0zFF.00)
"---
echo repeat(0zFF.00, 0zFF.00)
"---
echo strpart(0zFF.00, 0)
"---
echo substitute(0zFF.00, 'a', 'b', '')
"---
echo getbufline(0zFF.00, 1)
"---
echo bufnr(0zFF.00)
"---
echo winnr(0zFF.00)
"---
echo line(0zFF.00)
"---
echo col(0zFF.00)
"---
echo mode(0zFF.00)
"---
echo exists('0zFF.00')
"---
echo expand(0zFF.00)
"---
echo fnamemodify(0zFF.00, ':p')
"---
echo getreg(0zFF.00)
"---
echo feedkeys(0zFF.00)
"---
echo cursor(0zFF.00)
"---
echo cursor(1, 0zFF.00)
"---
echo setpos('.', 0zFF.00)
"---
echo setpos('.', [0zFF.00])
"---
echo winrestview(0zFF.00)
"---
echo winrestview({'lnum': 0zFF.00})
"---
echo cursor([1, 1, 0zFF.00])
"---
echo 0z0102 + 1
"---
echo 1 + 0z0102
"---
echo 0z0102 == 1
"---
echo 1 == 0z0102
"---
echo 0z0102 is 1
"---
echo 0z0102 isnot 1
"---
echo 0z0102 . 1
"---
echo 1 . 0z0102
"---
echo 0z0102[1]
"---
echo 0z0102[1:]
"---
echo 0z0102[:1]
"---
let b = 0z0102
let b[1] = 1
echo b
"---
let b = 0z0102
let b[0] = 1
echo b
"---
let b = 0z0102
let b[0:1] = 1
echo b
"---
let b = 0z0102
let b[1:1] = 0z0304
echo b
"---
let b = 0z0102
let b[0:1] = 0z0304
echo b
"---
let b = 0z0102
let b += 1
echo b
"---
let b = 0z0102
let b -= 1
echo b
"---
let b = 0z0102
let b .= 1
echo b
"---
let x = 1
let x += 0z01
echo x
"---
let x = 1
let x .= 0z01
echo x
"---
let x = 1
let x = 0z01
echo x
"---
echo add(0z0102, 1)
"---
echo insert(0z0102, 1)
"---
echo insert(0z0102, 1, 1)
"---
echo remove(0z0102, 1)
"---
echo remove(0z0102, 0, 1)
"---
echo get(0z0102, 1)
"---
echo index(0z0102, 1)
"---
echo index(0z0102, 1, 1)
"---
echo repeat(0z0102, 1)
"---
echo len(1)
"---
echo 0z0102->add(1)
"---
echo copy(1) deepcopy(1)
"---
echo map(0z0102, 1)
"---
echo filter(0z0102, 1)
"---
echo list2blob(1)
"---
echo blob2list(1)
"---
echo writefile(0z01, 1)
"---
echo writefile(0z01, 'bf', 1)
"---
echo readblob(1)
"---
echo readblob('bf', 1)
"---
call writefile(['a'], 'bf')
echo readblob('bf', 0, 1)
"---
echo reverse(1)
"---
echo reduce(0z0102, 1)
"---
echo reduce(1, {a, v -> a})
"---
echo items(1)
"---
let l = [1]
call extend(l, 0z01)
"---
echo extend(0z01, 1)
"---
echo extend(1, 0z01)
"---
echo [1] + 0z01
"---
echo 0z0102 + -1
"---
echo -1 + 0z0102
"---
echo 0z0102 == -1
"---
echo -1 == 0z0102
"---
echo 0z0102 is -1
"---
echo 0z0102 isnot -1
"---
echo 0z0102 . -1
"---
echo -1 . 0z0102
"---
echo 0z0102[-1]
"---
echo 0z0102[-1:]
"---
echo 0z0102[:-1]
"---
let b = 0z0102
let b[-1] = 1
echo b
"---
let b = 0z0102
let b[0] = -1
echo b
"---
let b = 0z0102
let b[0:1] = -1
echo b
"---
let b = 0z0102
let b[-1:1] = 0z0304
echo b
"---
let b = 0z0102
let b[0:-1] = 0z0304
echo b
"---
let b = 0z0102
let b += -1
echo b
"---
let b = 0z0102
let b -= -1
echo b
"---
let b = 0z0102
let b .= -1
echo b
"---
let x = -1
let x += 0z01
echo x
"---
let x = -1
let x .= 0z01
echo x
"---
let x = -1
let x = 0z01
echo x
"---
echo add(0z0102, -1)
"---
echo insert(0z0102, -1)
"---
echo insert(0z0102, 1, -1)
"---
echo remove(0z0102, -1)
"---
echo remove(0z0102, 0, -1)
"---
echo get(0z0102, -1)
"---
echo index(0z0102, -1)
"---
echo index(0z0102, 1, -1)
"---
echo repeat(0z0102, -1)
"---
echo len(-1)
"---
echo 0z0102->add(-1)
"---
echo copy(-1) deepcopy(-1)
"---
echo map(0z0102, -1)
"---
echo filter(0z0102, -1)
"---
echo list2blob(-1)
"---
echo blob2list(-1)
"---
echo writefile(0z01, -1)
"---
echo writefile(0z01, 'bf', -1)
"---
echo readblob(-1)
"---
echo readblob('bf', -1)
"---
call writefile(['a'], 'bf')
echo readblob('bf', 0, -1)
"---
echo reverse(-1)
"---
echo reduce(0z0102, -1)
"---
echo reduce(-1, {a, v -> a})
"---
echo items(-1)
"---
let l = [-1]
call extend(l, 0z01)
"---
echo extend(0z01, -1)
"---
echo extend(-1, 0z01)
"---
echo [1] + 0z01
"---
echo 0z0102 + 255
"---
echo 255 + 0z0102
"---
echo 0z0102 == 255
"---
echo 255 == 0z0102
"---
echo 0z0102 is 255
"---
echo 0z0102 isnot 255
"---
echo 0z0102 . 255
"---
echo 255 . 0z0102
"---
echo 0z0102[255]
"---
echo 0z0102[255:]
"---
echo 0z0102[:255]
"---
let b = 0z0102
let b[255] = 1
echo b
"---
let b = 0z0102
let b[0] = 255
echo b
"---
let b = 0z0102
let b[0:1] = 255
echo b
"---
let b = 0z0102
let b[255:1] = 0z0304
echo b
"---
let b = 0z0102
let b[0:255] = 0z0304
echo b
"---
let b = 0z0102
let b += 255
echo b
"---
let b = 0z0102
let b -= 255
echo b
"---
let b = 0z0102
let b .= 255
echo b
"---
let x = 255
let x += 0z01
echo x
"---
let x = 255
let x .= 0z01
echo x
"---
let x = 255
let x = 0z01
echo x
"---
echo add(0z0102, 255)
"---
echo insert(0z0102, 255)
"---
echo insert(0z0102, 1, 255)
"---
echo remove(0z0102, 255)
"---
echo remove(0z0102, 0, 255)
"---
echo get(0z0102, 255)
"---
echo index(0z0102, 255)
"---
echo index(0z0102, 1, 255)
"---
echo repeat(0z0102, 255)
"---
echo len(255)
"---
echo 0z0102->add(255)
"---
echo copy(255) deepcopy(255)
"---
echo map(0z0102, 255)
"---
echo filter(0z0102, 255)
"---
echo list2blob(255)
"---
echo blob2list(255)
"---
echo writefile(0z01, 255)
"---
echo writefile(0z01, 'bf', 255)
"---
echo readblob(255)
"---
echo readblob('bf', 255)
"---
call writefile(['a'], 'bf')
echo readblob('bf', 0, 255)
"---
echo reverse(255)
"---
echo reduce(0z0102, 255)
"---
echo reduce(255, {a, v -> a})
"---
echo items(255)
"---
let l = [255]
call extend(l, 0z01)
"---
echo extend(0z01, 255)
"---
echo extend(255, 0z01)
"---
echo [1] + 0z01
"---
echo 0z0102 + 256
"---
echo 256 + 0z0102
"---
echo 0z0102 == 256
"---
echo 256 == 0z0102
"---
echo 0z0102 is 256
"---
echo 0z0102 isnot 256
"---
echo 0z0102 . 256
"---
echo 256 . 0z0102
"---
echo 0z0102[256]
"---
echo 0z0102[256:]
"---
echo 0z0102[:256]
"---
let b = 0z0102
let b[256] = 1
echo b
"---
let b = 0z0102
let b[0] = 256
echo b
"---
let b = 0z0102
let b[0:1] = 256
echo b
"---
let b = 0z0102
let b[256:1] = 0z0304
echo b
"---
let b = 0z0102
let b[0:256] = 0z0304
echo b
"---
let b = 0z0102
let b += 256
echo b
"---
let b = 0z0102
let b -= 256
echo b
"---
let b = 0z0102
let b .= 256
echo b
"---
let x = 256
let x += 0z01
echo x
"---
let x = 256
let x .= 0z01
echo x
"---
let x = 256
let x = 0z01
echo x
"---
echo add(0z0102, 256)
"---
echo insert(0z0102, 256)
"---
echo insert(0z0102, 1, 256)
"---
echo remove(0z0102, 256)
"---
echo remove(0z0102, 0, 256)
"---
echo get(0z0102, 256)
"---
echo index(0z0102, 256)
"---
echo index(0z0102, 1, 256)
"---
echo repeat(0z0102, 256)
"---
echo len(256)
"---
echo 0z0102->add(256)
"---
echo copy(256) deepcopy(256)
"---
echo map(0z0102, 256)
"---
echo filter(0z0102, 256)
"---
echo list2blob(256)
"---
echo blob2list(256)
"---
echo writefile(0z01, 256)
"---
echo writefile(0z01, 'bf', 256)
"---
echo readblob(256)
"---
echo readblob('bf', 256)
"---
call writefile(['a'], 'bf')
echo readblob('bf', 0, 256)
"---
echo reverse(256)
"---
echo reduce(0z0102, 256)
"---
echo reduce(256, {a, v -> a})
"---
echo items(256)
"---
let l = [256]
call extend(l, 0z01)
"---
echo extend(0z01, 256)
"---
echo extend(256, 0z01)
"---
echo [1] + 0z01
"---
echo 0z0102 + 'a'
"---
echo 'a' + 0z0102
"---
echo 0z0102 == 'a'
"---
echo 'a' == 0z0102
"---
echo 0z0102 is 'a'
"---
echo 0z0102 isnot 'a'
"---
echo 0z0102 . 'a'
"---
echo 'a' . 0z0102
"---
echo 0z0102['a']
"---
echo 0z0102['a':]
"---
echo 0z0102[:'a']
"---
let b = 0z0102
let b['a'] = 1
echo b
"---
let b = 0z0102
let b[0] = 'a'
echo b
"---
let b = 0z0102
let b[0:1] = 'a'
echo b
"---
let b = 0z0102
let b['a':1] = 0z0304
echo b
"---
let b = 0z0102
let b[0:'a'] = 0z0304
echo b
"---
let b = 0z0102
let b += 'a'
echo b
"---
let b = 0z0102
let b -= 'a'
echo b
"---
let b = 0z0102
let b .= 'a'
echo b
"---
let x = 'a'
let x += 0z01
echo x
"---
let x = 'a'
let x .= 0z01
echo x
"---
let x = 'a'
let x = 0z01
echo x
"---
echo add(0z0102, 'a')
"---
echo insert(0z0102, 'a')
"---
echo insert(0z0102, 1, 'a')
"---
echo remove(0z0102, 'a')
"---
echo remove(0z0102, 0, 'a')
"---
echo get(0z0102, 'a')
"---
echo index(0z0102, 'a')
"---
echo index(0z0102, 1, 'a')
"---
echo repeat(0z0102, 'a')
"---
echo len('a')
"---
echo 0z0102->add('a')
"---
echo copy('a') deepcopy('a')
"---
echo map(0z0102, 'a')
"---
echo filter(0z0102, 'a')
"---
echo list2blob('a')
"---
echo blob2list('a')
"---
echo writefile(0z01, 'a')
"---
echo writefile(0z01, 'bf', 'a')
"---
echo readblob('a')
"---
echo readblob('bf', 'a')
"---
call writefile(['a'], 'bf')
echo readblob('bf', 0, 'a')
"---
echo reverse('a')
"---
echo reduce(0z0102, 'a')
"---
echo reduce('a', {a, v -> a})
"---
echo items('a')
"---
let l = ['a']
call extend(l, 0z01)
"---
echo extend(0z01, 'a')
"---
echo extend('a', 0z01)
"---
echo [1] + 0z01
"---
echo 0z0102 + []
"---
echo [] + 0z0102
"---
echo 0z0102 == []
"---
echo [] == 0z0102
"---
echo 0z0102 is []
"---
echo 0z0102 isnot []
"---
echo 0z0102 . []
"---
echo [] . 0z0102
"---
echo 0z0102[[]]
"---
echo 0z0102[[]:]
"---
echo 0z0102[:[]]
"---
let b = 0z0102
let b[[]] = 1
echo b
"---
let b = 0z0102
let b[0] = []
echo b
"---
let b = 0z0102
let b[0:1] = []
echo b
"---
let b = 0z0102
let b[[]:1] = 0z0304
echo b
"---
let b = 0z0102
let b[0:[]] = 0z0304
echo b
"---
let b = 0z0102
let b += []
echo b
"---
let b = 0z0102
let b -= []
echo b
"---
let b = 0z0102
let b .= []
echo b
"---
let x = []
let x += 0z01
echo x
"---
let x = []
let x .= 0z01
echo x
"---
let x = []
let x = 0z01
echo x
"---
echo add(0z0102, [])
"---
echo insert(0z0102, [])
"---
echo insert(0z0102, 1, [])
"---
echo remove(0z0102, [])
"---
echo remove(0z0102, 0, [])
"---
echo get(0z0102, [])
"---
echo index(0z0102, [])
"---
echo index(0z0102, 1, [])
"---
echo repeat(0z0102, [])
"---
echo len([])
"---
echo 0z0102->add([])
"---
echo copy([]) deepcopy([])
"---
echo map(0z0102, [])
"---
echo filter(0z0102, [])
"---
echo list2blob([])
"---
echo blob2list([])
"---
echo writefile(0z01, [])
"---
echo writefile(0z01, 'bf', [])
"---
echo readblob([])
"---
echo readblob('bf', [])
"---
call writefile(['a'], 'bf')
echo readblob('bf', 0, [])
"---
echo reverse([])
"---
echo reduce(0z0102, [])
"---
echo reduce([], {a, v -> a})
"---
echo items([])
"---
let l = [[]]
call extend(l, 0z01)
"---
echo extend(0z01, [])
"---
echo extend([], 0z01)
"---
echo [1] + 0z01
"---
echo 0z0102 + {}
"---
echo {} + 0z0102
"---
echo 0z0102 == {}
"---
echo {} == 0z0102
"---
echo 0z0102 is {}
"---
echo 0z0102 isnot {}
"---
echo 0z0102 . {}
"---
echo {} . 0z0102
"---
echo 0z0102[{}]
"---
echo 0z0102[{}:]
"---
echo 0z0102[:{}]
"---
let b = 0z0102
let b[{}] = 1
echo b
"---
let b = 0z0102
let b[0] = {}
echo b
"---
let b = 0z0102
let b[0:1] = {}
echo b
"---
let b = 0z0102
let b[{}:1] = 0z0304
echo b
"---
let b = 0z0102
let b[0:{}] = 0z0304
echo b
"---
let b = 0z0102
let b += {}
echo b
"---
let b = 0z0102
let b -= {}
echo b
"---
let b = 0z0102
let b .= {}
echo b
"---
let x = {}
let x += 0z01
echo x
"---
let x = {}
let x .= 0z01
echo x
"---
let x = {}
let x = 0z01
echo x
"---
echo add(0z0102, {})
"---
echo insert(0z0102, {})
"---
echo insert(0z0102, 1, {})
"---
echo remove(0z0102, {})
"---
echo remove(0z0102, 0, {})
"---
echo get(0z0102, {})
"---
echo index(0z0102, {})
"---
echo index(0z0102, 1, {})
"---
echo repeat(0z0102, {})
"---
echo len({})
"---
echo 0z0102->add({})
"---
echo copy({}) deepcopy({})
"---
echo map(0z0102, {})
"---
echo filter(0z0102, {})
"---
echo list2blob({})
"---
echo blob2list({})
"---
echo writefile(0z01, {})
"---
echo writefile(0z01, 'bf', {})
"---
echo readblob({})
"---
echo readblob('bf', {})
"---
call writefile(['a'], 'bf')
echo readblob('bf', 0, {})
"---
echo reverse({})
"---
echo reduce(0z0102, {})
"---
echo reduce({}, {a, v -> a})
"---
echo items({})
"---
let l = [{}]
call extend(l, 0z01)
"---
echo extend(0z01, {})
"---
echo extend({}, 0z01)
"---
echo [1] + 0z01
"---
echo 0z0102 + 1.5
"---
echo 1.5 + 0z0102
"---
echo 0z0102 == 1.5
"---
echo 1.5 == 0z0102
"---
echo 0z0102 is 1.5
"---
echo 0z0102 isnot 1.5
"---
echo 0z0102 . 1.5
"---
echo 1.5 . 0z0102
"---
echo 0z0102[1.5]
"---
echo 0z0102[1.5:]
"---
echo 0z0102[:1.5]
"---
let b = 0z0102
let b[1.5] = 1
echo b
"---
let b = 0z0102
let b[0] = 1.5
echo b
"---
let b = 0z0102
let b[0:1] = 1.5
echo b
"---
let b = 0z0102
let b[1.5:1] = 0z0304
echo b
"---
let b = 0z0102
let b[0:1.5] = 0z0304
echo b
"---
let b = 0z0102
let b += 1.5
echo b
"---
let b = 0z0102
let b -= 1.5
echo b
"---
let b = 0z0102
let b .= 1.5
echo b
"---
let x = 1.5
let x += 0z01
echo x
"---
let x = 1.5
let x .= 0z01
echo x
"---
let x = 1.5
let x = 0z01
echo x
"---
echo add(0z0102, 1.5)
"---
echo insert(0z0102, 1.5)
"---
echo insert(0z0102, 1, 1.5)
"---
echo remove(0z0102, 1.5)
"---
echo remove(0z0102, 0, 1.5)
"---
echo get(0z0102, 1.5)
"---
echo index(0z0102, 1.5)
"---
echo index(0z0102, 1, 1.5)
"---
echo repeat(0z0102, 1.5)
"---
echo len(1.5)
"---
echo 0z0102->add(1.5)
"---
echo copy(1.5) deepcopy(1.5)
"---
echo map(0z0102, 1.5)
"---
echo filter(0z0102, 1.5)
"---
echo list2blob(1.5)
"---
echo blob2list(1.5)
"---
echo writefile(0z01, 1.5)
"---
echo writefile(0z01, 'bf', 1.5)
"---
echo readblob(1.5)
"---
echo readblob('bf', 1.5)
"---
call writefile(['a'], 'bf')
echo readblob('bf', 0, 1.5)
"---
echo reverse(1.5)
"---
echo reduce(0z0102, 1.5)
"---
echo reduce(1.5, {a, v -> a})
"---
echo items(1.5)
"---
let l = [1.5]
call extend(l, 0z01)
"---
echo extend(0z01, 1.5)
"---
echo extend(1.5, 0z01)
"---
echo [1] + 0z01
"---
echo 0z0102 + v:true
"---
echo v:true + 0z0102
"---
echo 0z0102 == v:true
"---
echo v:true == 0z0102
"---
echo 0z0102 is v:true
"---
echo 0z0102 isnot v:true
"---
echo 0z0102 . v:true
"---
echo v:true . 0z0102
"---
echo 0z0102[v:true]
"---
echo 0z0102[v:true:]
"---
echo 0z0102[:v:true]
"---
let b = 0z0102
let b[v:true] = 1
echo b
"---
let b = 0z0102
let b[0] = v:true
echo b
"---
let b = 0z0102
let b[0:1] = v:true
echo b
"---
let b = 0z0102
let b[v:true:1] = 0z0304
echo b
"---
let b = 0z0102
let b[0:v:true] = 0z0304
echo b
"---
let b = 0z0102
let b += v:true
echo b
"---
let b = 0z0102
let b -= v:true
echo b
"---
let b = 0z0102
let b .= v:true
echo b
"---
let x = v:true
let x += 0z01
echo x
"---
let x = v:true
let x .= 0z01
echo x
"---
let x = v:true
let x = 0z01
echo x
"---
echo add(0z0102, v:true)
"---
echo insert(0z0102, v:true)
"---
echo insert(0z0102, 1, v:true)
"---
echo remove(0z0102, v:true)
"---
echo remove(0z0102, 0, v:true)
"---
echo get(0z0102, v:true)
"---
echo index(0z0102, v:true)
"---
echo index(0z0102, 1, v:true)
"---
echo repeat(0z0102, v:true)
"---
echo len(v:true)
"---
echo 0z0102->add(v:true)
"---
echo copy(v:true) deepcopy(v:true)
"---
echo map(0z0102, v:true)
"---
echo filter(0z0102, v:true)
"---
echo list2blob(v:true)
"---
echo blob2list(v:true)
"---
echo writefile(0z01, v:true)
"---
echo writefile(0z01, 'bf', v:true)
"---
echo readblob(v:true)
"---
echo readblob('bf', v:true)
"---
call writefile(['a'], 'bf')
echo readblob('bf', 0, v:true)
"---
echo reverse(v:true)
"---
echo reduce(0z0102, v:true)
"---
echo reduce(v:true, {a, v -> a})
"---
echo items(v:true)
"---
let l = [v:true]
call extend(l, 0z01)
"---
echo extend(0z01, v:true)
"---
echo extend(v:true, 0z01)
"---
echo [1] + 0z01
"---
echo 0z0102 + v:null
"---
echo v:null + 0z0102
"---
echo 0z0102 == v:null
"---
echo v:null == 0z0102
"---
echo 0z0102 is v:null
"---
echo 0z0102 isnot v:null
"---
echo 0z0102 . v:null
"---
echo v:null . 0z0102
"---
echo 0z0102[v:null]
"---
echo 0z0102[v:null:]
"---
echo 0z0102[:v:null]
"---
let b = 0z0102
let b[v:null] = 1
echo b
"---
let b = 0z0102
let b[0] = v:null
echo b
"---
let b = 0z0102
let b[0:1] = v:null
echo b
"---
let b = 0z0102
let b[v:null:1] = 0z0304
echo b
"---
let b = 0z0102
let b[0:v:null] = 0z0304
echo b
"---
let b = 0z0102
let b += v:null
echo b
"---
let b = 0z0102
let b -= v:null
echo b
"---
let b = 0z0102
let b .= v:null
echo b
"---
let x = v:null
let x += 0z01
echo x
"---
let x = v:null
let x .= 0z01
echo x
"---
let x = v:null
let x = 0z01
echo x
"---
echo add(0z0102, v:null)
"---
echo insert(0z0102, v:null)
"---
echo insert(0z0102, 1, v:null)
"---
echo remove(0z0102, v:null)
"---
echo remove(0z0102, 0, v:null)
"---
echo get(0z0102, v:null)
"---
echo index(0z0102, v:null)
"---
echo index(0z0102, 1, v:null)
"---
echo repeat(0z0102, v:null)
"---
echo len(v:null)
"---
echo 0z0102->add(v:null)
"---
echo copy(v:null) deepcopy(v:null)
"---
echo map(0z0102, v:null)
"---
echo filter(0z0102, v:null)
"---
echo list2blob(v:null)
"---
echo blob2list(v:null)
"---
echo writefile(0z01, v:null)
"---
echo writefile(0z01, 'bf', v:null)
"---
echo readblob(v:null)
"---
echo readblob('bf', v:null)
"---
call writefile(['a'], 'bf')
echo readblob('bf', 0, v:null)
"---
echo reverse(v:null)
"---
echo reduce(0z0102, v:null)
"---
echo reduce(v:null, {a, v -> a})
"---
echo items(v:null)
"---
let l = [v:null]
call extend(l, 0z01)
"---
echo extend(0z01, v:null)
"---
echo extend(v:null, 0z01)
"---
echo [1] + 0z01
"---
echo 0z0102 + 0z01
"---
echo 0z01 + 0z0102
"---
echo 0z0102 == 0z01
"---
echo 0z01 == 0z0102
"---
echo 0z0102 is 0z01
"---
echo 0z0102 isnot 0z01
"---
echo 0z0102 . 0z01
"---
echo 0z01 . 0z0102
"---
echo 0z0102[0z01]
"---
echo 0z0102[0z01:]
"---
echo 0z0102[:0z01]
"---
let b = 0z0102
let b[0z01] = 1
echo b
"---
let b = 0z0102
let b[0] = 0z01
echo b
"---
let b = 0z0102
let b[0:1] = 0z01
echo b
"---
let b = 0z0102
let b[0z01:1] = 0z0304
echo b
"---
let b = 0z0102
let b[0:0z01] = 0z0304
echo b
"---
let b = 0z0102
let b += 0z01
echo b
"---
let b = 0z0102
let b -= 0z01
echo b
"---
let b = 0z0102
let b .= 0z01
echo b
"---
let x = 0z01
let x += 0z01
echo x
"---
let x = 0z01
let x .= 0z01
echo x
"---
let x = 0z01
let x = 0z01
echo x
"---
echo add(0z0102, 0z01)
"---
echo insert(0z0102, 0z01)
"---
echo insert(0z0102, 1, 0z01)
"---
echo remove(0z0102, 0z01)
"---
echo remove(0z0102, 0, 0z01)
"---
echo get(0z0102, 0z01)
"---
echo index(0z0102, 0z01)
"---
echo index(0z0102, 1, 0z01)
"---
echo repeat(0z0102, 0z01)
"---
echo len(0z01)
"---
echo 0z0102->add(0z01)
"---
echo copy(0z01) deepcopy(0z01)
"---
echo map(0z0102, 0z01)
"---
echo filter(0z0102, 0z01)
"---
echo list2blob(0z01)
"---
echo blob2list(0z01)
"---
echo writefile(0z01, 0z01)
"---
echo writefile(0z01, 'bf', 0z01)
"---
echo readblob(0z01)
"---
echo readblob('bf', 0z01)
"---
call writefile(['a'], 'bf')
echo readblob('bf', 0, 0z01)
"---
echo reverse(0z01)
"---
echo reduce(0z0102, 0z01)
"---
echo reduce(0z01, {a, v -> a})
"---
echo items(0z01)
"---
let l = [0z01]
call extend(l, 0z01)
"---
echo extend(0z01, 0z01)
"---
echo extend(0z01, 0z01)
"---
echo [1] + 0z01
"---
echo 0z0102 + 0
"---
echo 0 + 0z0102
"---
echo 0z0102 == 0
"---
echo 0 == 0z0102
"---
echo 0z0102 is 0
"---
echo 0z0102 isnot 0
"---
echo 0z0102 . 0
"---
echo 0 . 0z0102
"---
echo 0z0102[0]
"---
echo 0z0102[0:]
"---
echo 0z0102[:0]
"---
let b = 0z0102
let b[0] = 1
echo b
"---
let b = 0z0102
let b[0] = 0
echo b
"---
let b = 0z0102
let b[0:1] = 0
echo b
"---
let b = 0z0102
let b[0:1] = 0z0304
echo b
"---
let b = 0z0102
let b[0:0] = 0z0304
echo b
"---
let b = 0z0102
let b += 0
echo b
"---
let b = 0z0102
let b -= 0
echo b
"---
let b = 0z0102
let b .= 0
echo b
"---
let x = 0
let x += 0z01
echo x
"---
let x = 0
let x .= 0z01
echo x
"---
let x = 0
let x = 0z01
echo x
"---
echo add(0z0102, 0)
"---
echo insert(0z0102, 0)
"---
echo insert(0z0102, 1, 0)
"---
echo remove(0z0102, 0)
"---
echo remove(0z0102, 0, 0)
"---
echo get(0z0102, 0)
"---
echo index(0z0102, 0)
"---
echo index(0z0102, 1, 0)
"---
echo repeat(0z0102, 0)
"---
echo len(0)
"---
echo 0z0102->add(0)
"---
echo copy(0) deepcopy(0)
"---
echo map(0z0102, 0)
"---
echo filter(0z0102, 0)
"---
echo list2blob(0)
"---
echo blob2list(0)
"---
echo writefile(0z01, 0)
"---
echo writefile(0z01, 'bf', 0)
"---
echo readblob(0)
"---
echo readblob('bf', 0)
"---
call writefile(['a'], 'bf')
echo readblob('bf', 0, 0)
"---
echo reverse(0)
"---
echo reduce(0z0102, 0)
"---
echo reduce(0, {a, v -> a})
"---
echo items(0)
"---
let l = [0]
call extend(l, 0z01)
"---
echo extend(0z01, 0)
"---
echo extend(0, 0z01)
"---
echo [1] + 0z01
