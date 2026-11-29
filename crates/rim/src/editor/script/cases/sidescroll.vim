set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu ss=0
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=5
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! $"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0 siso=5
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! h"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set nu ss=0
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 100|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set siso=3
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 3l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! k"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! e"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 200|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=10 siso=2
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 50|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 0"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! j"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=1
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ^"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! G"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=2 siso=100
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
vs | vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! ze"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 30l"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, map(range(1,30), "repeat(\"abcdefghij\", (v:val * 7) % 40 + 1)"))
set ss=0
sp | resize 6
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zL"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set nu
vs
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! gg"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 10|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 120|"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zH"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! w"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
"---
set nowrap ts=8 sw=8 noet
call setline(1, ["x\tz" . repeat("日本語", 30), repeat("0123456789", 20), "short", "", repeat("é", 150)])
set siso=40
redraw
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! zh"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 2zs"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! b"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")
execute "normal! 5zl"
echo winsaveview().leftcol col(".") virtcol(".") wincol() line("w0")