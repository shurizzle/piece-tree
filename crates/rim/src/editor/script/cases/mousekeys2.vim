call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("qa\<LeftMouse>q", "xt")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("qa\<LeftMouse>q", "x")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("qa\<2-LeftMouse>q", "xt")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 15, 10)
call feedkeys("qa\<ScrollWheelDown>\<S-ScrollWheelUp>q", "xt")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 4)
call feedkeys("qa\<LeftMouse>", "xt")
call nvim_input_mouse('left', 'drag', '', 0, 9, 12)
call feedkeys("\<LeftDrag>\<LeftRelease>q", "xt")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 6)
call feedkeys("qai\<LeftMouse>X\<Esc>q", "xt")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo getline(1, 6)
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("qa\<LeftMouse>q", "xt")
normal! gg
call nvim_input_mouse('left', 'press', '', 0, 9, 3)
call feedkeys("@a", "xt")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 15, 10)
call feedkeys("qa\<ScrollWheelDown>q", "xt")
normal! gg
call feedkeys("@a", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
nnoremap Q <LeftMouse>
call nvim_input_mouse('left', 'press', '', 0, 6, 9)
call feedkeys("qaQq", "xt")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
let @a = "\<LeftMouse>"
call nvim_input_mouse('left', 'press', '', 0, 8, 2)
call feedkeys("@a", "xt")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>")
let g:c = getcharstr()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 9, 3)
call feedkeys("\<RightMouse>")
let g:c = getchar(0)
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 9, 3)
call feedkeys("\<LeftMouse>")
echo getchar(1) v:mouse_win
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<2-LeftMouse>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 4, 7)
call feedkeys("\<C-S-LeftMouse>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 12, 20)
call feedkeys("\<ScrollWheelUp>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call feedkeys("\<LeftMouse>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 70)
call feedkeys("\<LeftRelease>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 11, 5)
call feedkeys("\<LeftMouse>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 5)
call feedkeys("\<LeftMouse>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 4, 4)
call feedkeys("\<MouseMove>a")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>b")
let g:c = getchar()
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 6, 8)
let g:c = getchar(0)
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar(0)
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'release', '', 0, 6, 8)
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('wheel', 'down', '', 0, 6, 8)
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
echo nvim_input("ab<Left>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
echo nvim_input("<LeftMouse>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
echo nvim_input("<LeftMouse><12,4>")
echo getmousepos()
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
echo nvim_input("<RightMouse><500,300>")
echo getmousepos()
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
echo nvim_input("<LeftMouse><3,3><LeftMouse><3,3><LeftMouse><3,3>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
echo nvim_input("<LeftMouse><3,3><LeftDrag><3,3>x")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
echo nvim_input("<Foo>x<lt>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
echo nvim_input("y<Lef")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo getchar(0)
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
echo nvim_input("<C-x><M-a><S-F3>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
echo nvim_input(3)
echo nvim_input("")
echo nvim_input([])
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
try
echo nvim_input("ab<C-c>x")
echo "after"
catch
echo v:exception
endtry
echo getchar(0)
let g:c = getchar(0)
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
try
echo nvim_input("ab\<C-c>x<C-S-c>")
catch
echo v:exception
endtry
echo getchar(0)
let g:c = getchar(0)
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar(0)
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("qa\<LeftMouse>q", "xt")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("qa\<LeftMouse>q", "x")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("qa\<2-LeftMouse>q", "xt")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 15, 10)
call feedkeys("qa\<ScrollWheelDown>\<S-ScrollWheelUp>q", "xt")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 4)
call feedkeys("qa\<LeftMouse>", "xt")
call nvim_input_mouse('left', 'drag', '', 0, 9, 12)
call feedkeys("\<LeftDrag>\<LeftRelease>q", "xt")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 6)
call feedkeys("qai\<LeftMouse>X\<Esc>q", "xt")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo getline(1, 6)
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("qa\<LeftMouse>q", "xt")
normal! gg
call nvim_input_mouse('left', 'press', '', 0, 9, 3)
call feedkeys("@a", "xt")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 15, 10)
call feedkeys("qa\<ScrollWheelDown>q", "xt")
normal! gg
call feedkeys("@a", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
nnoremap Q <LeftMouse>
call nvim_input_mouse('left', 'press', '', 0, 6, 9)
call feedkeys("qaQq", "xt")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
let @a = "\<LeftMouse>"
call nvim_input_mouse('left', 'press', '', 0, 8, 2)
call feedkeys("@a", "xt")
echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>")
let g:c = getcharstr()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 9, 3)
call feedkeys("\<RightMouse>")
let g:c = getchar(0)
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 9, 3)
call feedkeys("\<LeftMouse>")
echo getchar(1) v:mouse_win
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<2-LeftMouse>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 4, 7)
call feedkeys("\<C-S-LeftMouse>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 12, 20)
call feedkeys("\<ScrollWheelUp>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call feedkeys("\<LeftMouse>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 70)
call feedkeys("\<LeftRelease>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 11, 5)
call feedkeys("\<LeftMouse>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 5)
call feedkeys("\<LeftMouse>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 4, 4)
call feedkeys("\<MouseMove>a")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>b")
let g:c = getchar()
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 6, 8)
let g:c = getchar(0)
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar(0)
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'release', '', 0, 6, 8)
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('wheel', 'down', '', 0, 6, 8)
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
echo nvim_input("ab<Left>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
echo nvim_input("<LeftMouse>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
echo nvim_input("<LeftMouse><12,4>")
echo getmousepos()
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
echo nvim_input("<RightMouse><500,300>")
echo getmousepos()
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
echo nvim_input("<LeftMouse><3,3><LeftMouse><3,3><LeftMouse><3,3>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
echo nvim_input("<LeftMouse><3,3><LeftDrag><3,3>x")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
echo nvim_input("<Foo>x<lt>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
echo nvim_input("y<Lef")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo getchar(0)
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
echo nvim_input("<C-x><M-a><S-F3>")
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar()
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
echo nvim_input(3)
echo nvim_input("")
echo nvim_input([])
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
try
echo nvim_input("ab<C-c>x")
echo "after"
catch
echo v:exception
endtry
echo getchar(0)
let g:c = getchar(0)
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
try
echo nvim_input("ab\<C-c>x<C-S-c>")
catch
echo v:exception
endtry
echo getchar(0)
let g:c = getchar(0)
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
let g:c = getchar(0)
echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
