set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 30j"
execute "normal! 5l"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! G"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 50G"
execute "normal! zb"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, map(range(1, 100), "\"line\" . v:val . \" text\""))
redraw
execute "normal! 3G"
execute "normal! 10|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 10G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 5G"
execute "normal! 100|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! 20G"
execute "normal! zt"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, repeat([repeat("xy", 120)], 30))
redraw
execute "normal! G"
execute "normal! gg"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=0
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=3
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 1000|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! $"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 10})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": 60, "col": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 30, "lnum": 40})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 500, "lnum": 500})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"lnum": -4, "topline": -3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 5, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"curswant": 2147483647, "lnum": 20})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"leftcol": 3})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"skipcol": 160, "lnum": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"col": 100})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"topline": 3, "topfill": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
"---
set ts=8 sw=8 noet so=999
call setline(1, ["a"] + [repeat("0123456789", 300)] + map(range(1, 8), "\"l\" . v:val"))
sp | resize 5
redraw
execute "normal! 2G"
execute "normal! 2500|"
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call winrestview({"coladd": 2})
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
echo line("w0") line("w$") winline() line(".") col(".")
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]