set nowrap& wrap&
set ww=l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v9h\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal dh"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v9ly"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v3 y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V3g\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v9hy"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V9ld"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal vg$\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v3g\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v\<BS>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V2\<BS>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal dg\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c\<Right>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c3 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal yg$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v3ly"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V3 y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V3l\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v9hy"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal vhy"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c3g\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal dg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V9\<BS>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<C-h>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal Vh\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y3l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V3 y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V2\<BS>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d2\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V3\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V3ly"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v3l\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c9hZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal Vg\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V3\<C-h>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c3g\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v2\<BS>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V2\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal Vhd"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal dg$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal yl"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d9 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v\<C-h>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal vg$\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<C-h>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d9 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c2\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal  "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d2\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v9ld"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V \<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d3l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v4\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal dg\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal yh"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c3\<C-h>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v3\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y3l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<Left>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal  "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c2 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V4\<Right>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V9ld"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v2 y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v2 d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal g$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c9 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v9hd"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V3h\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c9\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal vh\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V2\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c3 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal dh"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v4\<Right>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c9hZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c3 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal vg\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v2\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v\<C-h>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<C-h>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V9ld"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c\<Right>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal Vhy"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c3g\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal cg$Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<Right>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal vg$y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c3hZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal vg\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal yh"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V9h\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c\<C-h>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal Vhd"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal yl"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal clZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal Vg\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d9 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d9 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V2\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c3\<C-h>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v9\<BS>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v3\<C-h>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<Right>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<C-h>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c3\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal Vh\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d2\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v\<BS>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c2\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<C-h>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal Vg\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c3g\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal vg\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal vg\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c3g\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y9 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c3\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal vg$d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<C-h>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v9 \<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<C-h>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c2 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal chZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal dg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c9\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V2\<BS>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal cg\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal Vld"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c\<C-h>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v4\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c3\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c2\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V3\<C-h>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V3\<Left>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<C-h>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V2 d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v3g\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c3lZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c2 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<Left>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal chZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal chZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y2\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal cg\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c3g\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V4\<Right>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal yl"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal clZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal yh"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal Vld"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal dg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d3l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal Vg\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<Left>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c3lZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal vg$d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal cg\<Home>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c3hZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V3\<C-h>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal yh"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v\<BS>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal Vg$\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c3\<C-h>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V3h\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal Vg\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c2 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V3\<C-h>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c2\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<C-h>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V3\<C-h>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V3ly"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal g$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal vg\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v2\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal yh"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V3l\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c3\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v3\<C-h>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c3\<C-h>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c9\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V4\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c\<C-h>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V\<Right>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c3hZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal dg\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c3\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v3ly"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v3 y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c2\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal dl"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V\<BS>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v9\<BS>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V9ld"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v3l\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V\<Right>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal clZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V9\<BS>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal dg$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V2\<BS>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c\<Right>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal g$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c\<Right>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal yg$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal g$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c2 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal Vg$\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V3 y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal Vg\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal Vg$d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V2\<BS>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal dh"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal Vg\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c9lZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v3h\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal g$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c9lZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V3\<Left>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal vg\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V9 y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal cg$Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v9l\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal vh\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<BS>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal chZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v2\<BS>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v9l\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal Vg\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal vh\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V3ld"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c\<C-h>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c3lZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v2\<BS>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c2 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<Right>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c3 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c2 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal Vl\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v4\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal Vl\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V9hy"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal Vg\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c3lZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal dg$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V9\<BS>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v9 \<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v3l\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v4\<Right>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<Left>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V\<C-h>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d3l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d9 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal cg\<Home>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V9 d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d9 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c3\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v3\<C-h>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V3\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal dg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V4\<Right>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v9 y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal Vg\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal yg$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 2\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 9 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d3l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c\<C-h>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V\<Right>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c9\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c2\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c\<Right>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V3 \<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal dl"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal clZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<BS>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c3hZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v2\<BS>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v3g\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal  "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c2\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal yh"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v3g\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 2\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal  "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c2\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c2 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c2\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v9l\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v9h\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal cg\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V2\<BS>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V2 y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v\<C-h>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal Vg\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V9\<BS>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal Vhy"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V\<Right>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c3\<C-h>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v2\<BS>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal Vg\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<Left>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<C-h>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v9\<BS>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal Vg$\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal dh"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c9lZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c2 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v4\<Right>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v2\<BS>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V3\<C-h>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal dg$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V3ly"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal yg\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<C-h>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal clZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal yg\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c9\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c9lZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V9hd"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal Vg\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<C-h>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V4\<Right>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V2\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal cg\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V3\<C-h>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v3\<C-h>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V2\<BS>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V3\<Left>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V3ld"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c3\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal yg$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v9hd"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v\<C-h>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V\<BS>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c9\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal Vg$\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c9 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c3\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c3g\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal chZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c3hZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V2 y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v3l\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c2 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v4\<Right>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V4\<Right>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal Vg\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c3g\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal Vg\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal dg\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal vg$d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V3l\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal Vh\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c\<Right>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v3hd"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<BS>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v3 y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal dg\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal \<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal cg$Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V3 \<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v2\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V4\<Right>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c9\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal vhd"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V3ld"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c3\<C-h>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v9 y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v4\<Right>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V\<BS>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c9\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c2\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c3\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal yg$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal vld"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V3\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v\<BS>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V4\<Right>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal cg$Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal g$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c9 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal g$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal yh"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal cg$Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c\<Right>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v3hd"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V3ld"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V2 d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal chZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d2\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V4\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v2\<BS>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v9 y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d3l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V9\<BS>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal vg$\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v2\<BS>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal Vg$\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v9 y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<C-h>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal vly"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c3\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c9\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal Vhd"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal clZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c9hZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal Vly"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal chZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<Right>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c3g\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c9lZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<Left>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y2\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal Vh\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V4\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c4\<Right>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal  "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c9 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal dl"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c9 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c2 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal yh"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v3l\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V9hy"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v3\<Left>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v3l\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c3lZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v2\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal Vg\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V4\<Right>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c2\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V \<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c9hZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V\<BS>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<Right>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal Vg$d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal Vg\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v2 \<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal Vg$y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal Vg\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 2\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal cg\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c3 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal vg$d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V9hd"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal yg\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal vl\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c\<C-h>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V9ld"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c3hZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal cg$Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v2\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c3lZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v9hd"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal Vg\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal yg$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V9hy"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v9l\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y2\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v3hd"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y9 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V\<C-h>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c\<C-h>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d9 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c2\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal Vhy"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal cg$Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<C-h>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c3\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V9 d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V\<Right>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V2 d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 2\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v3hd"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal dg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal clZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal chZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v3\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal yg$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d9 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal yg$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c2\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal Vg$y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 2\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v9ly"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<BS>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal vg\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V3\<C-h>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v2\<BS>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal Vhy"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal yg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v4\<Right>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<C-h>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<Right>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v\<Left>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V\<Right>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c4\<Right>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal chZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v\<BS>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y3l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal vl\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal yg\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v3l\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v2\<BS>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c2\<BS>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal g$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v2\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal dl"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal vl\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c9lZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<C-h>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c3hZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<Left>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y3l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c3 Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal cg$Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal yl"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c\<Left>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y2\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 4\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d2 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3g\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal g$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal dl"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V9h\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal dg$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v2\<BS>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y9 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal yg$"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V9h\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c\<C-h>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V3\<Left>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c3g\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V3 d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d3l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v\<BS>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V3g\<End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y9h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V3 \<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V3 d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y3\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal dg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal dg\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y\<Right>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v3g\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal dl"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v3\<Left>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal vg\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal Vld"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c9hZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<Left>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c\<Right>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal yl"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal vg$\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y\<C-h>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<BS>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V \<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d2\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal Vhd"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y9\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V3 y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,h,l
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V3\<C-h>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h,l
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d9l"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s,<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y3 "
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=h
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=>
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V\<C-h>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal c\<C-h>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c3hZ\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c2\<End>Z\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V2\<End>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=<,>
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y2\<BS>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=s,<,>
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3h"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
set nowrap& wrap&
set ww=l
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal X"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$')
"---
let g:T=['abc']
0put =g:T
normal! v
echo mode() mode(1)
"---
let g:T=['abc']
0put =g:T
normal! V
echo mode() mode(1)
"---
let g:T=['abc']
0put =g:T
execute "normal! \<C-v>"
echo mode() mode(1)
"---
let g:T=['abc']
0put =g:T
normal! vv
echo mode() mode(1)
"---
let g:T=['abc']
0put =g:T
normal! vVv
echo mode() mode(1)
"---
let g:T=['abc']
0put =g:T
normal! ivar\<Esc>
echo mode() mode(1)
"---
let g:T=['abc']
0put =g:T
execute "normal! v\<Esc>"
echo mode() mode(1)
"---
let g:T=['abc']
0put =g:T
normal! R
echo mode() mode(1)
"---
let g:T=['abc']
0put =g:T
normal! i\<C-o>
echo mode() mode(1)
"---
set ww=x
echo &ww
set ww?
setglobal ww?
"---
set ww=b,s,x
echo &ww
set ww?
setglobal ww?
"---
set ww+=h
echo &ww
set ww?
setglobal ww?
"---
set ww-=s
echo &ww
set ww?
setglobal ww?
"---
set ww&
echo &ww
set ww?
setglobal ww?
"---
set ww=<,>
echo &ww
set ww?
setglobal ww?
"---
set ww?
echo &ww
set ww?
setglobal ww?
"---
set ww^=l
echo &ww
set ww?
setglobal ww?
"---
set ww+=b
echo &ww
set ww?
setglobal ww?
"---
set ww=bsh
echo &ww
set ww?
setglobal ww?
"---
set ww+=h,l
echo &ww
set ww?
setglobal ww?
"---
set ww-=b
echo &ww
set ww?
setglobal ww?
"---
set whichwrap=b,s,h,l,<,>,[,],~
echo &ww
set ww?
setglobal ww?
"---
set ww=b,,s
echo &ww
set ww?
setglobal ww?
"---
set ww=,
echo &ww
set ww?
setglobal ww?
"---
set ww+=x
echo &ww
set ww?
setglobal ww?
"---
set invww
echo &ww
set ww?
setglobal ww?
"---
set ww!
echo &ww
set ww?
setglobal ww?
"---
set noww
echo &ww
set ww?
setglobal ww?
"---
set ww=b ww+=s
echo &ww
set ww?
setglobal ww?
"---
set ww=h,h
echo &ww
set ww?
setglobal ww?
"---
set ww=]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal g\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3\<Home>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 20~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 3~\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal d\<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal i\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal gu\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal i\<Left>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d3\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal a\<Right>\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal R\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal Aab\<Right>\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal i\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal iab\<Left>\<Left>\<Left>\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal A\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal ~"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal v\<Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=<,>,[,]
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal d\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal a\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=[,]
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal R\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal I\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,~
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c\<Home>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal O\<Right>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=~,[,]
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G$
redraw
execute "normal 3ia\<Left>\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s,h,l,<,>,[,],~
let g:T = ["Hello World", "MiXed CaSe", "ünï ÇÖdé", "ab cd"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal g~\<Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
set ww=b,s
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal o\<Left>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal d\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal d\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal gu\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal 2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-End>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 9\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal y\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal j\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal d\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal y\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 3G0
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 3G
redraw
execute "normal d\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal v\<C-End>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["a\tb", "\tc", "d"]
0put =g:T
$delete _
normal! gg0
normal! 2G3l
redraw
execute "normal g~\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal v\<C-Home>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! G$
redraw
execute "normal \<C-Home>x"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["  lead", "trail  ", "", "mid dle text"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! $
redraw
execute "normal \<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 4G
redraw
execute "normal c\<C-End>X\<Esc>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V\<C-End>y"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["single"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal 9\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["abc", "de", "", "fghij", "k"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal d2\<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
normal! 2G
redraw
execute "normal \<C-End>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["x", "", "", "y"]
0put =g:T
$delete _
normal! gg0
normal! 2G$
redraw
execute "normal y3\<C-Home>"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
"---
let g:T = ["日本語", "テキスト", "", "abc"]
0put =g:T
$delete _
normal! gg0
redraw
execute "normal V\<C-Home>d"
echo string(getline(1,'$')) getcurpos() string(getreg('"')) mode() line('$') string(getpos("'[")) string(getpos("']"))
