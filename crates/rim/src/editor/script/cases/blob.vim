echo 0z
"---
echo 0z00
"---
echo 0z0102030405
"---
echo 0z01.02.03.04.05
"---
echo 0z0102.0304.05
"---
echo 0zFF
"---
echo 0zabcdef
"---
echo 0z1
"---
echo 0z123
"---
echo 0zg
"---
echo 0z01.
"---
echo 0z01.0
"---
echo 0Z01
"---
echo 0z01 . 'a'
"---
echo 'a' . 0z01
"---
echo 0z01 + 1
"---
echo 1 + 0z01
"---
echo 0z01 - 0z01
"---
echo 0z01 * 2
"---
echo 0z01 + 0z02
"---
echo 0z01 + []
"---
echo [] + 0z01
"---
echo 0z + 0z
"---
echo 0z01 == 0z01
"---
echo 0z01 != 0z01
"---
echo 0z01 == 0z02
"---
echo 0z01 == 0z0102
"---
echo 0z01 == 1
"---
echo 1 == 0z01
"---
echo 0z01 == []
"---
echo 0z01 < 0z02
"---
echo 0z01 > 0z02
"---
echo 0z01 =~ 0z01
"---
echo 0z01 is 0z01
"---
echo 0z01 isnot 0z01
"---
echo 0z01 is 1
"---
let b = 0z01
echo b is b
"---
echo 0z01 ==? 0z01
"---
echo 0z01 ==# 0z01
"---
echo type(0z)
"---
echo type(0z01)
"---
echo string(0z)
"---
echo string(0z01020304050607)
"---
echo string([0z01, 0z])
"---
echo string({'a': 0z0102})
"---
echo [0z01, 0z0203]
"---
echo {'a': 0z0102}
"---
echo {0z01: 1}
"---
echo [1, 2][0z01]
"---
echo 0z01[0]
"---
echo 0z010203[1]
"---
echo 0z010203[-1]
"---
echo 0z010203[3]
"---
echo 0z010203[-4]
"---
echo 0z010203[1:]
"---
echo 0z010203[:1]
"---
echo 0z010203[1:1]
"---
echo 0z010203[2:1]
"---
echo 0z010203[-2:]
"---
echo 0z010203[5:]
"---
echo 0z010203[-9:1]
"---
echo 0z010203[1:-1]
"---
echo 0z010203[0:-4]
"---
echo 0z010203['a']
"---
echo 0z010203[[]]
"---
echo 0z010203[{}]
"---
echo 0z010203[1.5]
"---
echo 0z010203[v:true]
"---
echo 0z010203[v:null]
"---
echo !0z
"---
echo !0z01
"---
echo -0z01
"---
echo +0z01
"---
echo !!0z01
"---
echo 0z01 ? 1 : 2
"---
echo 0z ? 1 : 2
"---
echo 0z01 && 1
"---
echo 0z || 0
"---
echo 0z01 .. 'x'
"---
echo 0z01 . 0z02
"---
echo 1.5 + 0z01
"---
echo 0z01 + 1.5
"---
echo v:true + 0z01
"---
echo 0z01 == v:null
"---
echo 0z == v:null
"---
echo 0z == v:_null_blob
"---
echo v:_null_blob
"---
echo string(v:_null_blob)
"---
echo type(v:_null_blob)
"---
echo v:t_blob
"---
echo 0z01 =~# 'x'
"---
echo 0z01 !~ 'x'
"---
echo 0z01 >= 0z01
"---
echo 0z01 <= 0z01
"---
echo 0z01 isnot 0z01
"---
echo 0z01 is# 0z01
"---
echo len(0z010203)
"---
echo len(0z)
"---
echo empty(0z)
"---
echo empty(0z00)
"---
echo empty(v:_null_blob)
"---
echo 0z010203[1]
"---
echo 0z010203 [1]
"---
echo 0z0102->len()
"---
echo 0z0102->type()
"---
echo 0z0102->string()
"---
echo (0z0102)[0]
"---
echo 0z0102 . ''
"---
echo '' . 0z0102
"---
echo 0z0102 . 0z
"---
let b = 0z0102
let b
echo b
let c = b
let c
"---
let b = 0z0102
let b .= 'a'
"---
let b = 0z0102
let b += 0z03
echo b
"---
let b = 0z0102
let c = b
let b += 0z03
echo c b
"---
let b = 0z0102
let b += 1
"---
let b = 0z0102
let b -= 0z01
"---
let b = 0z0102
let b *= 2
"---
let b = 0z0102
let b .= 0z01
"---
let b = 0z0102
let b ..= 'x'
"---
let n = 1
let n += 0z01
"---
let s = 'a'
let s .= 0z01
"---
let l = [1]
let l += 0z01
"---
let b = 0z0102
let b += []
"---
let b = 0z
let b += 0z
"---
let b = 0z01
let b += v:_null_blob
echo b
"---
let b = v:_null_blob
let b += 0z01
echo b
"---
let b = 0z0102
unlet b
echo b
"---
let b = 0z0102
let g:x = b
let g:

"---
let b = 0z0102
let [x, y] = b
"---
let b = 0z0102
let [x; y] = b
"---
let [x, y] = [0z01, 0z02]
echo x y
"---
let b = 0z0102
echo b . 'x'
"---
let b = 0z0102
echo 'x' . b
"---
let b = 0z0102
echo b b b
"---
let b = 0z0102
echo string(b) . 'x'
"---
let b = 0z0102
echomsg b
"---
let b = 0z0102
echoerr b
"---
let b = 0z0102
execute b
"---
let b = 0z0102
execute 'echo' b
"---
let b = 0z0102
call setline(1, b)
"---
let b = 0z0102
echo b == copy(b)
"---
let b = v:_null_blob
let b += 0z01
echo b v:_null_blob
"---
let b = 0z01
let b += v:_null_blob
echo b
"---
let b = v:_null_blob
lockvar b
echo islocked('b') v:_null_blob
let c = v:_null_blob
call add(c, 1)
echo c
"---
let b = v:_null_blob
let c = b
let b[0] = 1
echo b c v:_null_blob
"---
let l = [v:_null_blob]
let l[0][0] = 5
echo l v:_null_blob
"---
let d = {'k': v:_null_blob}
let d.k[0] = 5
echo d v:_null_blob
"---
let b = v:_null_blob
let b += 0z01
let b[0] = 7
echo b v:_null_blob
