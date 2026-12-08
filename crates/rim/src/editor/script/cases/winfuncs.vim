let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(1, 'a')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(2, 'b')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(3, 'c')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(0, 'c')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(1, 'b')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(1, 'b', 'def')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(4, 'a')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(4, 'a', 'def')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(-1, 'a')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(1, '')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(3, '')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(1, '&wrap')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(1, '&tabstop')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(1, '&nosuch')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(1, '&nosuch', 'x')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(1000, 'a')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(1001, 'b')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(1002, 'c')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar([], 'a')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar(1, [])
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo getwinvar('1', 'a')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
let d = getwinvar(1, '&')
echo sort(keys(d))
echo d.wrap d.number d.foldcolumn d.foldexpr d.scroll d.list type(d.foldcolumn)
"---
echo type(&foldcolumn) type(&foldexpr) &foldcolumn &foldexpr
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo gettabwinvar(1, 1, 'a')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo gettabwinvar(0, 1, 'a')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo gettabwinvar(1, 3, 'c')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo gettabwinvar(2, 1, 'a')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo gettabwinvar(2, 1, 'a', 'def')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo gettabwinvar(1, 4, 'a', 'def')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo gettabwinvar(-1, 1, 'a')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo gettabwinvar(1, 0, '')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo gettabwinvar([], 1, 'a')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo gettabwinvar(1, 1, '&list')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
call setwinvar(1, 'x', 10)
echo getwinvar(1, 'x') getwinvar(2, 'x', 'none') w:
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
call setwinvar(1, '&wrap', 0)
echo getwinvar(1, '&wrap') getwinvar(2, '&wrap') &wrap
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
call setwinvar(1, '&number', 1)
echo getwinvar(1, '&number') &number winnr()
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
call setwinvar(0, 'y', 'z')
echo w:
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
call setwinvar(9, 'y', 'z')
echo w:
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
call setwinvar(1, '&nosuch', 1)
echo 'after'
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
call setwinvar(1, '&tabstop', 'x')
echo 'after'
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
call settabwinvar(1, 2, 'q', 5)
echo getwinvar(2, 'q')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
call settabwinvar(2, 2, 'q', 5)
echo getwinvar(2, 'q', 'none')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
call settabwinvar(0, 3, '&list', 1)
echo getwinvar(3, '&list')
"---
call setwinvar(1, 'x', 1)
echo w:x
"---
let t:a = 1
echo gettabvar(1, 'a') gettabvar(0, 'a') gettabvar(2, 'a') gettabvar(2, 'a', 'def') gettabvar(1, 'b', 'def') gettabvar(1, '')
"---
echo gettabvar(1, '&tabstop', 'def') gettabvar(1, '&tabstop')
"---
call settabvar(1, 'z', [1])
echo t:z gettabvar(1, 'z')
"---
call settabvar(2, 'z', [1])
echo exists('t:z')
"---
call settabvar(0, 'z', 2)
echo t:
"---
echo gettabvar([], 'a')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo tabpagenr()
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo tabpagenr('$')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo tabpagenr('#')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo tabpagenr('x')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo tabpagenr([])
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo tabpagenr(1)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo tabpagewinnr(1)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo tabpagewinnr(0)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo tabpagewinnr(2)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo tabpagewinnr(1, '$')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo tabpagewinnr(1, '#')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo tabpagewinnr(1, 'j')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo tabpagewinnr(1, 'x')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo tabpagewinnr(2, '$')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo tabpagewinnr(-1)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
wincmd w
echo tabpagewinnr(1, '#')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
enew
echo tabpagebuflist()
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
enew
echo tabpagebuflist(1)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
enew
echo tabpagebuflist(0)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
enew
echo tabpagebuflist(2)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
enew
echo tabpagebuflist([])
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
let t:v = 1
echo map(gettabinfo(), 'sort(items(v:val))')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
let t:v = 1
echo map(gettabinfo(1), 'sort(items(v:val))')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
let t:v = 1
echo map(gettabinfo(0), 'sort(items(v:val))')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
let t:v = 1
echo map(gettabinfo(2), 'sort(items(v:val))')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
let t:v = 1
echo map(gettabinfo('x'), 'sort(items(v:val))')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_id2win(1000) win_id2tabwin(1000)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_id2win(1001) win_id2tabwin(1001)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_id2win(1002) win_id2tabwin(1002)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_id2win(1003) win_id2tabwin(1003)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_id2win(0) win_id2tabwin(0)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_id2win(-1) win_id2tabwin(-1)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_id2win('1000') win_id2tabwin('1000')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_id2win([]) win_id2tabwin([])
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
enew
echo win_findbuf(1) win_findbuf(2) win_findbuf(3) win_findbuf(0) win_findbuf(bufnr())
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_execute(1000, 'echo winnr()')
echo winnr()
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_execute(1000, 'let w:e = 9')
echo getwinvar(3, 'e') getwinvar(1, 'e')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_execute(1003, 'echo 1')
echo 'x'
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_execute(1000, ['echo 1', 'echo 2'])
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_execute(1000, 'echo winnr()', 'silent')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_execute(1000, 'echo winnr()', '')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_execute(1000, 'call nosuch()')
echo 'after'
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_execute(1000, 'normal! ix')
echo getline(1)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_execute(win_getid(), 'echo winnr()')
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_screenpos(1)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_screenpos(2)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_screenpos(3)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_screenpos(0)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_screenpos(4)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_screenpos(1000)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_screenpos(1002)
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo win_screenpos(-1)
"---
echo win_screenpos(1)
"---
echo winrestcmd()
"---
let w:a = 1
split
let w:b = 2
vsplit
let w:c = 3
echo winrestcmd()
"---
split
resize 5
echo winrestcmd()
"---
vsplit
vertical resize 20
split
echo winrestcmd()
