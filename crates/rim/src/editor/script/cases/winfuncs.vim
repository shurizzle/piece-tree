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
"---
split
vsplit
let r = win_splitmove(1, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(1, 2, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(1, 2, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(1, 2, {'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(1, 2, {'rightbelow': 0})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(1, 2, {'vertical': 1, 'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(1, 2, {'size': 5})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(1, 2, {'vertical': 1, 'size': 10})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(1, 3, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(1, 3, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(2, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(2, 1, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(2, 1, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(2, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(2, 3, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(2, 3, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(2, 3, {'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(2, 3, {'rightbelow': 0})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(2, 3, {'vertical': 1, 'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(2, 3, {'size': 5})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(2, 3, {'vertical': 1, 'size': 10})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(3, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(3, 1, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(3, 1, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(3, 1, {'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(3, 1, {'rightbelow': 0})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(3, 1, {'vertical': 1, 'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(3, 1, {'size': 5})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(3, 1, {'vertical': 1, 'size': 10})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(3, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(3, 2, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_splitmove(3, 2, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(1, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_separator(1, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(1, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_separator(1, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(1, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_separator(1, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(1, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_separator(1, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_separator(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(1, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_separator(1, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(2, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(2, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(2, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(2, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(2, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(2, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(3, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_separator(3, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(3, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_separator(3, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(3, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_separator(3, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(3, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_separator(3, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(3, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_separator(3, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_statusline(3, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
let r = win_move_separator(3, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(1, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(1, 2, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(1, 2, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(1, 2, {'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(1, 2, {'rightbelow': 0})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(1, 2, {'vertical': 1, 'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(1, 2, {'size': 5})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(1, 2, {'vertical': 1, 'size': 10})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(1, 3, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(1, 3, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(1, 4)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(1, 4, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(1, 4, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(2, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(2, 1, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(2, 1, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(2, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(2, 3, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(2, 3, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(2, 4)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(2, 4, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(2, 4, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(2, 4, {'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(2, 4, {'rightbelow': 0})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(2, 4, {'vertical': 1, 'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(2, 4, {'size': 5})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(2, 4, {'vertical': 1, 'size': 10})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(3, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(3, 1, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(3, 1, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(3, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(3, 2, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(3, 2, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(3, 4)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(3, 4, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(3, 4, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(4, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(4, 1, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(4, 1, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(4, 1, {'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(4, 1, {'rightbelow': 0})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(4, 1, {'vertical': 1, 'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(4, 1, {'size': 5})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(4, 1, {'vertical': 1, 'size': 10})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(4, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(4, 2, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(4, 2, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(4, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(4, 3, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_splitmove(4, 3, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(1, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(1, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(1, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(1, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(1, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(1, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(1, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(1, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(1, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(1, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(2, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(2, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(2, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(2, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(2, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(2, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(2, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(2, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(2, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(2, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(2, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(2, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(3, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(3, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(3, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(3, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(3, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(3, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(3, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(3, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(3, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(3, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(3, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(3, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(4, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(4, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(4, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(4, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(4, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(4, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(4, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(4, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(4, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(4, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_statusline(4, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
split
split
let r = win_move_separator(4, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(1, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(1, 2, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(1, 2, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(1, 2, {'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(1, 2, {'rightbelow': 0})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(1, 2, {'vertical': 1, 'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(1, 2, {'size': 5})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(1, 2, {'vertical': 1, 'size': 10})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(1, 3, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(1, 3, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(1, 4)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(1, 4, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(1, 4, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(2, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(2, 1, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(2, 1, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(2, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(2, 3, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(2, 3, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(2, 4)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(2, 4, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(2, 4, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(2, 4, {'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(2, 4, {'rightbelow': 0})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(2, 4, {'vertical': 1, 'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(2, 4, {'size': 5})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(2, 4, {'vertical': 1, 'size': 10})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(3, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(3, 1, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(3, 1, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(3, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(3, 2, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(3, 2, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(3, 4)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(3, 4, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(3, 4, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(4, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(4, 1, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(4, 1, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(4, 1, {'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(4, 1, {'rightbelow': 0})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(4, 1, {'vertical': 1, 'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(4, 1, {'size': 5})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(4, 1, {'vertical': 1, 'size': 10})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(4, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(4, 2, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(4, 2, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(4, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(4, 3, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_splitmove(4, 3, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(1, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(1, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(1, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(1, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(1, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(1, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(1, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(1, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(1, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(1, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(2, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(2, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(2, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(2, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(2, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(2, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(2, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(2, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(2, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(2, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(2, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(2, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(3, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(3, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(3, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(3, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(3, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(3, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(3, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(3, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(3, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(3, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(3, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(3, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(4, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(4, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(4, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(4, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(4, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(4, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(4, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(4, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(4, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(4, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_statusline(4, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
split
let r = win_move_separator(4, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(1, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(1, 2, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(1, 2, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(1, 2, {'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(1, 2, {'rightbelow': 0})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(1, 2, {'vertical': 1, 'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(1, 2, {'size': 5})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(1, 2, {'vertical': 1, 'size': 10})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(1, 3, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(1, 3, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(2, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(2, 1, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(2, 1, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(2, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(2, 3, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(2, 3, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(2, 3, {'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(2, 3, {'rightbelow': 0})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(2, 3, {'vertical': 1, 'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(2, 3, {'size': 5})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(2, 3, {'vertical': 1, 'size': 10})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(3, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(3, 1, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(3, 1, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(3, 1, {'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(3, 1, {'rightbelow': 0})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(3, 1, {'vertical': 1, 'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(3, 1, {'size': 5})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(3, 1, {'vertical': 1, 'size': 10})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(3, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(3, 2, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_splitmove(3, 2, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(1, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(1, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(1, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(1, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(1, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(1, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(1, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(1, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(1, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(1, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(2, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(2, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(2, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(2, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(2, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(2, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(2, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(2, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(2, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(2, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(2, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(2, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(3, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(3, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(3, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(3, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(3, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(3, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(3, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(3, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(3, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(3, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_statusline(3, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
vsplit
let r = win_move_separator(3, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(1, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(1, 2, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(1, 2, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(1, 2, {'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(1, 2, {'rightbelow': 0})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(1, 2, {'vertical': 1, 'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(1, 2, {'size': 5})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(1, 2, {'vertical': 1, 'size': 10})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(1, 3, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(1, 3, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(1, 4)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(1, 4, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(1, 4, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(2, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(2, 1, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(2, 1, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(2, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(2, 3, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(2, 3, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(2, 4)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(2, 4, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(2, 4, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(2, 4, {'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(2, 4, {'rightbelow': 0})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(2, 4, {'vertical': 1, 'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(2, 4, {'size': 5})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(2, 4, {'vertical': 1, 'size': 10})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(3, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(3, 1, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(3, 1, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(3, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(3, 2, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(3, 2, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(3, 4)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(3, 4, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(3, 4, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(4, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(4, 1, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(4, 1, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(4, 1, {'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(4, 1, {'rightbelow': 0})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(4, 1, {'vertical': 1, 'rightbelow': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(4, 1, {'size': 5})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(4, 1, {'vertical': 1, 'size': 10})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(4, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(4, 2, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(4, 2, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(4, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(4, 3, {})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_splitmove(4, 3, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(1, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(1, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(1, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(1, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(1, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(1, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(1, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(1, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(1, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(1, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(2, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(2, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(2, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(2, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(2, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(2, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(2, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(2, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(2, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(2, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(2, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(2, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(3, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(3, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(3, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(3, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(3, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(3, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(3, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(3, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(3, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(3, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(3, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(3, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(4, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(4, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(4, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(4, -3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(4, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(4, -1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(4, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(4, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(4, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(4, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_statusline(4, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
vsplit
wincmd j
vsplit
let r = win_move_separator(4, 30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
let r = win_splitmove(1, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
let r = win_splitmove(9, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
let r = win_splitmove(1, 9)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
let r = win_splitmove(0, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
let r = win_splitmove(1, 2, [])
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
let r = win_splitmove(1, 2, 'x')
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
let r = win_splitmove('x', 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
let r = win_move_statusline(9, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
let r = win_move_separator(9, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
let r = win_move_statusline(1, 'x')
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
let r = win_move_separator(1, 'x')
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
let r = win_move_statusline(0, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
let r = win_move_separator(0, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
let r = win_move_statusline(1000, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
let r = win_move_separator(1000, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
let r = win_move_statusline(1, [])
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
let r = win_move_separator(1, [])
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
let r = win_move_statusline(1, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
let r = win_move_statusline(1, -2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
set laststatus=2
let r = win_move_statusline(1, -2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
set laststatus=2
let r = win_move_statusline(1, -2)
let r = win_move_statusline(1, 5)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
set ch=3
split
let r = win_move_statusline(2, 5)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
set wfh
split
let r = win_move_statusline(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
set wfh
split
let r = win_move_statusline(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
vsplit
set wfw
vsplit
let r = win_move_separator(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
set wmh=0
split
split
let r = win_move_statusline(1, -30)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
set wmw=0
vsplit
vsplit
let r = win_move_separator(2, -60)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
set noea
split
vsplit
let r = win_splitmove(3, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
set sb spr
split
vsplit
let r = win_splitmove(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
set sb spr
split
vsplit
let r = win_splitmove(1, 3, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
set ls=1
split
let r = win_splitmove(1, 2)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
set ls=1
vsplit
let r = win_splitmove(2, 1)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
au WinEnter * echo 'enter' win_getid()
au WinLeave * echo 'leave' win_getid()
let r = win_splitmove(2, 1, {'vertical': 1})
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
split
au WinEnter * echo 'enter' win_getid()
let r = win_splitmove(1, 3)
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
call win_execute(win_getid(2), 'let r = win_splitmove(1, 2)')
echo [r, winlayout(), winrestcmd(), win_getid(), &ch]
"---
split
let r = win_splitmove(1, 2)
echo getwininfo()->map({_, w -> [w.winid, w.height, w.width, w.winrow, w.wincol]})
"---
split
normal! 5G
let r = win_move_statusline(1, -3)
echo [r, winheight(1), winheight(2), line('w0', 1000), line('w0', 1001)]
