set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 3j
execute "silent normal 3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
execute "silent normal g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 20zl
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
normal! gg0
redraw
normal! $
execute "silent normal y100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 85|
execute "silent normal dgm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 50l
execute "silent normal dg$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! $
execute "silent normal dgj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 3j
execute "silent normal vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! $
execute "silent normal Vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 0w
execute "silent normal yg0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 85|
execute "silent normal 2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
execute "silent normal Vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal y3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 3j
execute "silent normal cg_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 85|
execute "silent normal yg^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 3j
execute "silent normal 40gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal 2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 30|
execute "silent normal V2gky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
execute "silent normal 100gMx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 3j
execute "silent normal yg$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 20zl
execute "silent normal ygm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 0w
execute "silent normal d101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 30|
execute "silent normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
normal! gg0
redraw
normal! $
execute "silent normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 150|
execute "silent normal d100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
execute "silent normal y101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal Vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal y100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
normal! gg0
redraw
normal! 120|
execute "silent normal d3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 85|
execute "silent normal c3g_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 3j
execute "silent normal y101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 120|
execute "silent normal g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 150|
execute "silent normal y101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 50l
execute "silent normal v2g0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 3j
execute "silent normal ygm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 150|
execute "silent normal yg^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 150|
execute "silent normal c2g0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 0w
execute "silent normal V2gmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
execute "silent normal v101gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal c2g0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 150|
execute "silent normal ygM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal y100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 50l
execute "silent normal ygM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 20zl
execute "silent normal dg_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 0w
execute "silent normal Vgmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 120|
execute "silent normal vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 150|
execute "silent normal y100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 150|
execute "silent normal V2g0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 85|
execute "silent normal c2gkX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal Vgky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
execute "silent normal d101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
normal! gg0
redraw
normal! 85|
execute "silent normal ygM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! $
execute "silent normal 2gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 150|
execute "silent normal g\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 3j
execute "silent normal yg0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 120|
execute "silent normal VgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
execute "silent normal v2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal v2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 0w
execute "silent normal dgM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal y2gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 85|
execute "silent normal cg\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! $
execute "silent normal vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal cg0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal c2gkX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! $
execute "silent normal y101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 120|
execute "silent normal d40gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 0w
execute "silent normal c3g$X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
execute "silent normal y2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 85|
execute "silent normal 101gMx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! $
execute "silent normal 3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 50l
execute "silent normal v2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 50l
execute "silent normal dg^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 85|
execute "silent normal y3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 50l
execute "silent normal V3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 30|
execute "silent normal dg0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 20zl
execute "silent normal v2gmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 20zl
execute "silent normal cg0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal d2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 0w
execute "silent normal c2gjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal d2gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 120|
execute "silent normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 150|
execute "silent normal c101gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 150|
execute "silent normal ygj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal Vg0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 0w
execute "silent normal y101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 50l
execute "silent normal c2gjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 85|
execute "silent normal v100gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 30|
execute "silent normal ygk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal yg0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 30|
execute "silent normal V40gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 30|
execute "silent normal dgM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal yg$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 85|
execute "silent normal vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 85|
execute "silent normal vgmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
normal! gg0
redraw
normal! 20zl
execute "silent normal VgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 30|
execute "silent normal 2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 120|
execute "silent normal dg\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 30|
execute "silent normal V2gmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 50l
execute "silent normal VgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 85|
execute "silent normal d3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal y3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal ygk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! $
execute "silent normal y2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! $
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 85|
execute "silent normal Vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal vgmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 30|
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! $
execute "silent normal c40gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal 3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 85|
execute "silent normal V100gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 30|
execute "silent normal Vgmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 85|
execute "silent normal cg\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 0w
execute "silent normal v2gmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal d40gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal V3g$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 85|
execute "silent normal 40gMx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! $
execute "silent normal gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal cg0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal y100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 30|
execute "silent normal dgj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 30|
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 20zl
execute "silent normal 2g0x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 150|
execute "silent normal gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal 2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 50l
execute "silent normal g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 50l
execute "silent normal Vgky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
normal! gg0
redraw
normal! $
execute "silent normal vg0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal cg\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal d3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal Vgmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 85|
execute "silent normal dgk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
execute "silent normal cg\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
execute "silent normal 0gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 85|
execute "silent normal g^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 3j
execute "silent normal VgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 50l
execute "silent normal cgmX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! $
execute "silent normal cg^X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
normal! gg0
redraw
execute "silent normal c2g0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 150|
execute "silent normal g^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 20zl
execute "silent normal d40gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 30|
execute "silent normal 2gmx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 30|
execute "silent normal vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 20zl
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 120|
execute "silent normal V3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
execute "silent normal V3g$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 20zl
execute "silent normal dgM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 30|
execute "silent normal c2g0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 85|
execute "silent normal 2gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal V2gky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
execute "silent normal V101gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
normal! gg0
redraw
normal! $
execute "silent normal y3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal c2gmX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 0w
execute "silent normal vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 85|
execute "silent normal Vg0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 120|
execute "silent normal 2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 85|
execute "silent normal 2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 50l
execute "silent normal y2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal 2gjx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 3j
execute "silent normal y100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
normal! $
execute "silent normal c3g_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! $
execute "silent normal y2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal dg\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal v3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal c0gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal c2gmX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal d100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 150|
execute "silent normal vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal g0x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
execute "silent normal gjx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 50l
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! $
execute "silent normal d2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 20zl
execute "silent normal dgM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! $
execute "silent normal vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 3j
execute "silent normal dg$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 120|
execute "silent normal g^x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 0w
execute "silent normal ygj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 50l
execute "silent normal v2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 120|
execute "silent normal g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 85|
execute "silent normal 40gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 0w
execute "silent normal c3g_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 20zl
execute "silent normal c40gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 20zl
execute "silent normal vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 3j
execute "silent normal 2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 0w
execute "silent normal 3g$x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal y100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! $
execute "silent normal gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 3j
execute "silent normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 50l
execute "silent normal 3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal c100gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal d40gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! $
execute "silent normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal V2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! $
execute "silent normal dgM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 0w
execute "silent normal g\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal d100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal v2gky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal c100gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 50l
execute "silent normal v3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 120|
execute "silent normal 2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 120|
execute "silent normal dg0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal v2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 120|
execute "silent normal ygj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal V2gmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 50l
execute "silent normal vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! $
execute "silent normal V0gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal 101gMx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 30|
execute "silent normal ygm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 3j
execute "silent normal Vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 150|
execute "silent normal ygM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! $
execute "silent normal ygj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 50l
execute "silent normal dgm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 50l
execute "silent normal 40gMx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal cg0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal V101gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! $
execute "silent normal c2gmX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 50l
execute "silent normal vgmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 120|
execute "silent normal 2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 120|
execute "silent normal ygk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 30|
execute "silent normal yg$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 50l
execute "silent normal d100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! $
execute "silent normal cgmX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 30|
execute "silent normal dg0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
normal! gg0
redraw
execute "silent normal v2g0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 20zl
execute "silent normal gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set list
normal! gg0
redraw
execute "silent normal v101gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal v101gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 85|
execute "silent normal v40gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 150|
execute "silent normal Vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
normal! $
execute "silent normal cg0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 120|
execute "silent normal 40gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal d3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal cgjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 0w
execute "silent normal cg$X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
execute "silent normal dgM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal 40gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 150|
execute "silent normal Vg0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal d0gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 30|
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 85|
execute "silent normal 100gMx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal dgj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 20zl
execute "silent normal ygm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal y40gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 50l
execute "silent normal v2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal yg$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
execute "silent normal d40gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 150|
execute "silent normal g^x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! $
execute "silent normal V3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 0w
execute "silent normal vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
normal! gg0
redraw
normal! 120|
execute "silent normal gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 30|
execute "silent normal ygM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 0w
execute "silent normal v2gky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 0w
execute "silent normal vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal 0gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 120|
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 3j
execute "silent normal d100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal 101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 50l
execute "silent normal g^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal ygM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 50l
execute "silent normal Vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 0w
execute "silent normal Vg0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 85|
execute "silent normal Vgky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 50l
execute "silent normal vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 50l
execute "silent normal Vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 150|
execute "silent normal g^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 20zl
execute "silent normal cg\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! $
execute "silent normal V2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 30|
execute "silent normal 2gkx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 0w
execute "silent normal v3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal 2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 50l
execute "silent normal y3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal c101gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 150|
execute "silent normal ygj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! $
execute "silent normal 0gMx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal v0gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal dg_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 85|
execute "silent normal c3g_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
execute "silent normal cg$X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 50l
execute "silent normal v3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! $
execute "silent normal cg_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 3j
execute "silent normal v3g$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 0w
execute "silent normal y100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 50l
execute "silent normal gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal VgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 85|
execute "silent normal vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 150|
execute "silent normal V2gmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal 2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 3j
execute "silent normal c100gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal dgm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal 100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 120|
execute "silent normal vg0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 150|
execute "silent normal VgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal cgmX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal c2gjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal v3g$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
execute "silent normal vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 150|
execute "silent normal dg_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 20zl
execute "silent normal dgm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 150|
execute "silent normal y0gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal y3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 150|
execute "silent normal c2g0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal dgM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 50l
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! $
execute "silent normal Vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 50l
execute "silent normal v2g0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal 101gMx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 30|
execute "silent normal gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 150|
execute "silent normal v101gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal 2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 120|
execute "silent normal c3g$X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 0w
execute "silent normal Vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 50l
execute "silent normal yg_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal v100gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 3j
execute "silent normal v3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal dg0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 150|
execute "silent normal vg0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 3j
execute "silent normal dg^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 50l
execute "silent normal VgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 85|
execute "silent normal d3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 150|
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! $
execute "silent normal 2g0x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 30|
execute "silent normal y3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 0w
execute "silent normal Vgky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
execute "silent normal v2g0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 120|
execute "silent normal cg^X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! $
execute "silent normal dgM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 50l
execute "silent normal y101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
execute "silent normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal Vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
execute "silent normal v0gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! $
execute "silent normal 40gMx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! $
execute "silent normal c40gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal dgj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 50l
execute "silent normal cg$X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 50l
execute "silent normal d3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 150|
execute "silent normal 2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 150|
execute "silent normal V2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! $
execute "silent normal ygj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 150|
execute "silent normal dg^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 3j
execute "silent normal VgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 3j
execute "silent normal Vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
execute "silent normal d2gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 30|
execute "silent normal Vg0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 3j
execute "silent normal cgmX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
execute "silent normal Vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 50l
execute "silent normal v2g0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal c2gjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 120|
execute "silent normal c2gjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 50l
execute "silent normal 3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 50l
execute "silent normal gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal Vgmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 85|
execute "silent normal y2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 150|
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 50l
execute "silent normal d3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal v0gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal ygk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 0w
execute "silent normal cgmX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 30|
execute "silent normal yg_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 30|
execute "silent normal d2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal y0gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 3j
execute "silent normal Vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
execute "silent normal dg\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 0w
execute "silent normal v0gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal 3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 120|
execute "silent normal vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 120|
execute "silent normal dgM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 3j
execute "silent normal yg^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal 2gkx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 0w
execute "silent normal vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
execute "silent normal gmx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 120|
execute "silent normal gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 3j
execute "silent normal V3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 120|
execute "silent normal v0gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 85|
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 30|
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 0w
execute "silent normal dg$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 20zl
execute "silent normal y0gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 85|
execute "silent normal 100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal c3g_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 120|
execute "silent normal dg^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal Vgky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 150|
execute "silent normal 3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 30|
execute "silent normal y2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal g0x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 50l
execute "silent normal d3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 3j
execute "silent normal d2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set list
normal! gg0
redraw
execute "silent normal Vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 30|
execute "silent normal 3g$x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal y2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 120|
execute "silent normal yg_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal dg_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set list
normal! gg0
redraw
execute "silent normal c3g$X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
normal! gg0
redraw
normal! 20zl
execute "silent normal cgjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 30|
execute "silent normal c3g$X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 0w
execute "silent normal cg0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal ygk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal 101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal v2gmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal V2g0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 0w
execute "silent normal d0gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal d2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal 3g$x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 150|
execute "silent normal d2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 85|
execute "silent normal dgj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal Vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 50l
execute "silent normal cgkX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 0w
execute "silent normal vgmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 50l
execute "silent normal V2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
execute "silent normal 3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 150|
execute "silent normal c3g$X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal Vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! $
execute "silent normal v0gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! $
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 85|
execute "silent normal v3g$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 0w
execute "silent normal yg_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 30|
execute "silent normal ygM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 50l
execute "silent normal 2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 120|
execute "silent normal v101gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal g\<Home>x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 3j
execute "silent normal V3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal V40gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! $
execute "silent normal v2gky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
execute "silent normal d3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 50l
execute "silent normal V3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 50l
execute "silent normal c101gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! $
execute "silent normal ygk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! $
execute "silent normal g$x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 50l
execute "silent normal V2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal cg0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 150|
execute "silent normal g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 50l
execute "silent normal g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 20zl
execute "silent normal V3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! $
execute "silent normal cg_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 150|
execute "silent normal y2gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 3j
execute "silent normal cg0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! $
execute "silent normal y2gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! $
execute "silent normal cgkX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal c101gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal d2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
execute "silent normal 2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal ygk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 30|
execute "silent normal c2gjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal V3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 85|
execute "silent normal gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! $
execute "silent normal y2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
normal! gg0
redraw
normal! 120|
execute "silent normal c100gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal V3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 30|
execute "silent normal gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 85|
execute "silent normal yg$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 0w
execute "silent normal cgmX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
execute "silent normal c0gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 50l
execute "silent normal ygM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! $
execute "silent normal 100gMx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal cg\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 150|
execute "silent normal v101gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! $
execute "silent normal Vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 30|
execute "silent normal cg\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 150|
execute "silent normal y0gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 3j
execute "silent normal y101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 50l
execute "silent normal y101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 30|
execute "silent normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 120|
execute "silent normal Vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 150|
execute "silent normal g_x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 85|
execute "silent normal ygj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal c3g_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 50l
execute "silent normal v101gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 85|
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 0w
execute "silent normal cgmX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal Vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal V2g0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal 3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal cgkX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 3j
execute "silent normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! $
execute "silent normal dg\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 3j
execute "silent normal g^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 20zl
execute "silent normal cg\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 30|
execute "silent normal d100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 120|
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 3j
execute "silent normal ygk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 3j
execute "silent normal y2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 30|
execute "silent normal y101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 50l
execute "silent normal cg_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 50l
execute "silent normal V2g0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
execute "silent normal dg\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 85|
execute "silent normal 3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal VgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 150|
execute "silent normal Vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal V3g$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 120|
execute "silent normal dg_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 0w
execute "silent normal cg\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 3j
execute "silent normal y2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 0w
execute "silent normal c40gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 150|
execute "silent normal ygk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal 2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 30|
execute "silent normal dgM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
execute "silent normal v101gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal y2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 150|
execute "silent normal d2gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 30|
execute "silent normal d101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal d3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! $
execute "silent normal cg^X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 50l
execute "silent normal dgm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 30|
execute "silent normal V2g0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal d3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 150|
execute "silent normal vgky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 20zl
execute "silent normal c2gkX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! $
execute "silent normal vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 3j
execute "silent normal cg\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal V100gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 150|
execute "silent normal cg^X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 85|
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 150|
execute "silent normal c101gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 3j
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 30|
execute "silent normal vg0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
execute "silent normal Vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 50l
execute "silent normal yg$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal 100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal Vgmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal d3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 50l
execute "silent normal y100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal dgM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal y3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 120|
execute "silent normal c2gkX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 3j
execute "silent normal vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
execute "silent normal cgjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
execute "silent normal Vg0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 50l
execute "silent normal c101gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 20zl
execute "silent normal Vgmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal 3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal vg0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal 101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 50l
execute "silent normal Vg0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 3j
execute "silent normal gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 50l
execute "silent normal y2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal v0gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! $
execute "silent normal dg_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal V40gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 150|
execute "silent normal v2g0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
execute "silent normal gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 85|
execute "silent normal y40gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal VgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! $
execute "silent normal VgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal cg_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 50l
execute "silent normal ygk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 150|
execute "silent normal v3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 85|
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal yg$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal cg^X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 50l
execute "silent normal cgkX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 85|
execute "silent normal V2g0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! $
execute "silent normal 100gMx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! $
execute "silent normal gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 50l
execute "silent normal y2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 150|
execute "silent normal g\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 50l
execute "silent normal v40gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 0w
execute "silent normal c2gkX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 0w
execute "silent normal g^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal d2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 85|
execute "silent normal d2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! $
execute "silent normal dgm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 30|
execute "silent normal vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 0w
execute "silent normal V2gky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 50l
execute "silent normal d100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 20zl
execute "silent normal ygk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 50l
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 85|
execute "silent normal V2g0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal d2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 30|
execute "silent normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 30|
execute "silent normal v2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
execute "silent normal V2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! $
execute "silent normal cg0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal y2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 150|
execute "silent normal v0gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 85|
execute "silent normal 101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 150|
execute "silent normal d2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 85|
execute "silent normal Vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 0w
execute "silent normal c100gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! $
execute "silent normal cg_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 85|
execute "silent normal Vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! $
execute "silent normal yg0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 120|
execute "silent normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
execute "silent normal Vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 85|
execute "silent normal Vgmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 50l
execute "silent normal Vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 50l
execute "silent normal 0gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 30|
execute "silent normal g$x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 120|
execute "silent normal d0gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 50l
execute "silent normal c100gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 50l
execute "silent normal y3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set list
normal! gg0
redraw
execute "silent normal g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal 2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! $
execute "silent normal 0gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 50l
execute "silent normal ygk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! $
execute "silent normal yg_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! $
execute "silent normal cgjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal V2gmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 20zl
execute "silent normal d3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 3j
execute "silent normal y2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal dgM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 120|
execute "silent normal Vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 0w
execute "silent normal g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 3j
execute "silent normal d100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! $
execute "silent normal vgky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 85|
execute "silent normal d3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 150|
execute "silent normal dgM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 20zl
execute "silent normal c3g$X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 150|
execute "silent normal ygm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal d100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 50l
execute "silent normal d2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal dg^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 50l
execute "silent normal gmx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
execute "silent normal yg^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 120|
execute "silent normal v0gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 20zl
execute "silent normal y2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
execute "silent normal V2g0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! $
execute "silent normal v40gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
execute "silent normal dgj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! $
execute "silent normal d2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 0w
execute "silent normal V40gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 50l
execute "silent normal dg_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 3j
execute "silent normal vgky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 50l
execute "silent normal dg_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal c2gkX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 85|
execute "silent normal dgk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal v3g$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 3j
execute "silent normal c2gjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
execute "silent normal vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 50l
execute "silent normal 0gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 50l
execute "silent normal V3g$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 30|
execute "silent normal dgk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 0w
execute "silent normal dgj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 3j
execute "silent normal cg_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 3j
execute "silent normal g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal cg\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 150|
execute "silent normal Vgky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal cg0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 120|
execute "silent normal gmx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal Vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal cgjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 85|
execute "silent normal cg_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 3j
execute "silent normal Vg0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 0w
execute "silent normal c2gjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
execute "silent normal v2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 3j
execute "silent normal gmx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 0w
execute "silent normal gjx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 20zl
execute "silent normal yg_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
execute "silent normal Vgmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal y100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 120|
execute "silent normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal V2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 0w
execute "silent normal VgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 120|
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal d2gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 150|
execute "silent normal d100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 20zl
execute "silent normal y101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 50l
execute "silent normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 0w
execute "silent normal y3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal Vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 120|
execute "silent normal cgjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 0w
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 3j
execute "silent normal v0gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 120|
execute "silent normal V2gky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 150|
execute "silent normal c3g_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 0w
execute "silent normal VgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 50l
execute "silent normal y101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 85|
execute "silent normal c2g0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 30|
execute "silent normal y2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal cg$X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 3j
execute "silent normal V2gmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 120|
execute "silent normal Vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 20zl
execute "silent normal v2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 120|
execute "silent normal y100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 50l
execute "silent normal dg0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 30|
execute "silent normal VgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 20zl
execute "silent normal vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 150|
execute "silent normal vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 50l
execute "silent normal d3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
execute "silent normal gjx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 50l
execute "silent normal ygM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 150|
execute "silent normal vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! $
execute "silent normal cgkX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 120|
execute "silent normal cg_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! $
execute "silent normal Vgmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal g\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! $
execute "silent normal V101gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 120|
execute "silent normal v2g0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal v2gky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 30|
execute "silent normal g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
execute "silent normal Vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
execute "silent normal 3g$x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 0w
execute "silent normal V2gmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 20zl
execute "silent normal 101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 0w
execute "silent normal c2gjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
execute "silent normal vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal Vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 0w
execute "silent normal c2g0X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 120|
execute "silent normal cg_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 85|
execute "silent normal cg^X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal 2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
execute "silent normal ygM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 20zl
execute "silent normal 100gMx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 30|
execute "silent normal y2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 3j
execute "silent normal gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 30|
execute "silent normal dg$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 50l
execute "silent normal dgk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 50l
execute "silent normal 2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal g\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 30|
execute "silent normal yg_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! $
execute "silent normal V101gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 50l
execute "silent normal y100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 120|
execute "silent normal c2gjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 3j
execute "silent normal Vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 20zl
execute "silent normal dg^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 20zl
execute "silent normal v3g$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 0w
execute "silent normal vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 30|
execute "silent normal gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal y2gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 30|
execute "silent normal Vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 20zl
execute "silent normal vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 20zl
execute "silent normal Vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 85|
execute "silent normal vgky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 50l
execute "silent normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal v2gky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! $
execute "silent normal d101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
normal! gg0
redraw
execute "silent normal y2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 85|
execute "silent normal dgM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 3j
execute "silent normal dg\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 0w
execute "silent normal 2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 120|
execute "silent normal c0gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 85|
execute "silent normal d101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! $
execute "silent normal vgky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 0w
execute "silent normal yg^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 150|
execute "silent normal g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 30|
execute "silent normal 2gmx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal Vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
execute "silent normal dg^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 0w
execute "silent normal g0x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 3j
execute "silent normal ygk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal v2gmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 150|
execute "silent normal 2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 20zl
execute "silent normal Vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 85|
execute "silent normal y101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal V2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 120|
execute "silent normal V2gmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 3j
execute "silent normal dgk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 50l
execute "silent normal 3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
execute "silent normal V0gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 30|
execute "silent normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 120|
execute "silent normal gmx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 0w
execute "silent normal g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 50l
execute "silent normal d2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 30|
execute "silent normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 20zl
execute "silent normal d2gm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal v3g$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 150|
execute "silent normal Vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal vg0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal y2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal c2gmX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 120|
execute "silent normal V2gmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
execute "silent normal 40gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 20zl
execute "silent normal 100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal V40gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set list
normal! gg0
redraw
execute "silent normal g^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal v40gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal 40gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 20zl
execute "silent normal gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 120|
execute "silent normal gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 50l
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
execute "silent normal V2gjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal Vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 50l
execute "silent normal yg0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 150|
execute "silent normal V100gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 85|
execute "silent normal Vg$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 150|
execute "silent normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set list
normal! gg0
redraw
execute "silent normal V0gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 30|
execute "silent normal 2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 30|
execute "silent normal c3g_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 3j
execute "silent normal gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal dg^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 0w
execute "silent normal cgmX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal c101gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 50l
execute "silent normal y0gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
execute "silent normal vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal v2gky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 85|
execute "silent normal ygM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 120|
execute "silent normal c3g_X\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 0w
execute "silent normal vg0y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 20zl
execute "silent normal dg$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 3j
execute "silent normal c2gmX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 20zl
execute "silent normal dgm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal gMx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal 2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal d101gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 30|
execute "silent normal V101gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 3j
execute "silent normal ygk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
normal! gg0
redraw
normal! 30|
execute "silent normal 100gMx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 0w
execute "silent normal Vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu | vs | vertical resize 30
normal! gg0
redraw
normal! 150|
execute "silent normal 3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 30|
execute "silent normal d100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! $
execute "silent normal 40gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! $
execute "silent normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
execute "silent normal cgmX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! $
execute "silent normal g^"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 50l
execute "silent normal vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal g\<Home>x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set list
normal! gg0
redraw
normal! 50l
execute "silent normal vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 120|
execute "silent normal g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 30|
execute "silent normal 3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 150|
execute "silent normal dgj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 0w
execute "silent normal c2gkX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal 100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 30|
execute "silent normal 2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 30|
execute "silent normal V3g$y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 0w
execute "silent normal 2gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal ygk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 0w
execute "silent normal Vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 85|
execute "silent normal 0gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal 100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! $
execute "silent normal y40gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 30|
execute "silent normal v2gky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 50l
execute "silent normal g\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 20zl
execute "silent normal vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 50l
execute "silent normal d3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 120|
execute "silent normal d2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 120|
execute "silent normal ygM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 30|
execute "silent normal 40gMx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! $
execute "silent normal y3g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 50l
execute "silent normal dgj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 120|
execute "silent normal 100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 30|
execute "silent normal V3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal vgky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 120|
execute "silent normal 2g0x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 150|
execute "silent normal d2gk"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 120|
execute "silent normal cgjX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 50l
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal v40gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 120|
execute "silent normal d3g_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal vgky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 150|
execute "silent normal Vg_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 0w
execute "silent normal VgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 10zl
normal! 60|
execute "silent normal yg_"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
execute "silent normal y2gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 50l
execute "silent normal V2gky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu nowrap
normal! gg0
redraw
normal! 20zl
execute "silent normal dgm"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 0w
execute "silent normal v40gMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 3j
execute "silent normal Vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
normal! 85|
execute "silent normal dgM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal Vgmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 3j
execute "silent normal y2gj"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
execute "silent normal v2gmy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
normal! gg0
redraw
normal! 120|
execute "silent normal 40gMx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal 100gM"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal c100gMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 150|
execute "silent normal dg\<Home>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set sidescrolloff=3 nowrap
normal! gg0
redraw
normal! 3j
execute "silent normal V3g_y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 85|
execute "silent normal d2g0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 85|
execute "silent normal gkx"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nowrap
normal! gg0
redraw
normal! 50l
execute "silent normal vgMy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set rnu
normal! gg0
redraw
execute "silent normal Vg^y"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
set ts=4
normal! gg0
redraw
normal! 0w
execute "silent normal g0x"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 0w
execute "silent normal yg0"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["\ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs \ttab\tseparated\twords\tand more tabs ", "second"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 20zl
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 120|
execute "silent normal Vgky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト日本語のテキスト", "abc"]
0put =g:T
$delete _
set nu
normal! gg0
redraw
normal! 85|
execute "silent normal vgky"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  indented text here and there   indented text here and there   indented text here and there   indented text here and there ", "short", ""]
0put =g:T
$delete _
set nu cpo+=n
normal! gg0
redraw
normal! 85|
execute "silent normal g$"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["  word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word word ", "tail line"]
0put =g:T
$delete _
vs | vertical resize 23
normal! gg0
redraw
normal! 50l
execute "silent normal vgjy"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
"---
set tabstop=8 nonumber nowrap& wrap&
let g:T = ["aaaaaaaaaa bbbbbbbbbb"]
0put =g:T
$delete _
set wrap numberwidth=8 nu
normal! gg0
redraw
normal! 3j
execute "silent normal cgMX\<Esc>"
echo string(getline(1,'$')) getcurpos() virtcol('.') string(getreg('"')) line('w0')
