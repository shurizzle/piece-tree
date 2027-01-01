call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 7, 3)
execute "normal! \<LeftMouse>"
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call feedkeys("\<ScrollWheelDown>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 4, 8)
call feedkeys("\<LeftMouse>\<LeftRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 4)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 9, 12)
call feedkeys("\<LeftDrag>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 4)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 6, 1)
call feedkeys("\<LeftDrag>\<LeftRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 6)
call feedkeys("\<LeftMouse>\<LeftDrag>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<2-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<3-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<4-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
set mousemodel=extend
call nvim_input_mouse('left', 'press', '', 0, 2, 2)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'press', '', 0, 8, 9)
call feedkeys("\<RightMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 2)
call feedkeys("v", "x")
call nvim_input_mouse('left', 'press', '', 0, 5, 7)
call feedkeys("\<S-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
set mousemodel=extend
call nvim_input_mouse('left', 'press', '', 0, 4, 14)
call feedkeys("\<S-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
set mousemodel=extend
call nvim_input_mouse('left', 'press', '', 0, 9, 14)
call feedkeys("\<S-RightMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 15, 10)
call feedkeys("\<ScrollWheelDown>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
normal! 30Gzt
call nvim_input_mouse('left', 'press', '', 0, 1, 1)
call feedkeys("\<ScrollWheelUp>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
set nowrap
call nvim_input_mouse('left', 'press', '', 0, 3, 3)
call feedkeys("\<ScrollWheelRight>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 3)
call feedkeys("\<S-ScrollWheelDown>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 14, 2)
execute "normal! \<ScrollWheelDown>\<ScrollWheelDown>"
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 6)
call feedkeys("i\<LeftMouse>X\<Esc>", "x")
echo getline(1, 8)
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 0)
call feedkeys("A\<ScrollWheelDown>Y\<Esc>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call feedkeys("vj", "x")
call nvim_input_mouse('left', 'press', '', 0, 8, 2)
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
nnoremap <F2> <LeftMouse>
call nvim_input_mouse('left', 'press', '', 0, 6, 9)
call feedkeys("\<F2>", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
nmap Q <LeftMouse>
call nvim_input_mouse('left', 'press', '', 0, 10, 0)
call feedkeys("Q", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
nnoremap Q <ScrollWheelDown>
call nvim_input_mouse('left', 'press', '', 0, 13, 20)
call feedkeys("Q", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
nnoremap Q <LeftMouse>
nnoremap W <LeftDrag>
call nvim_input_mouse('left', 'press', '', 0, 1, 1)
call feedkeys("Q", "xt")
call nvim_input_mouse('left', 'drag', '', 0, 5, 5)
call feedkeys("W", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 11, 5)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 7, 5)
call feedkeys("\<LeftDrag>\<LeftRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 5)
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 4, 4)
call feedkeys("3\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 7, 3)
execute "normal! \<LeftMouse>"
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call feedkeys("\<ScrollWheelDown>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 4, 8)
call feedkeys("\<LeftMouse>\<LeftRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 4)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 9, 12)
call feedkeys("\<LeftDrag>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 4)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 6, 1)
call feedkeys("\<LeftDrag>\<LeftRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 6)
call feedkeys("\<LeftMouse>\<LeftDrag>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<2-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<3-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<4-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
set mousemodel=extend
call nvim_input_mouse('left', 'press', '', 0, 2, 2)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'press', '', 0, 8, 9)
call feedkeys("\<RightMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 2)
call feedkeys("v", "x")
call nvim_input_mouse('left', 'press', '', 0, 5, 7)
call feedkeys("\<S-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
set mousemodel=extend
call nvim_input_mouse('left', 'press', '', 0, 4, 14)
call feedkeys("\<S-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
set mousemodel=extend
call nvim_input_mouse('left', 'press', '', 0, 9, 14)
call feedkeys("\<S-RightMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 15, 10)
call feedkeys("\<ScrollWheelDown>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
normal! 30Gzt
call nvim_input_mouse('left', 'press', '', 0, 1, 1)
call feedkeys("\<ScrollWheelUp>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
set nowrap
call nvim_input_mouse('left', 'press', '', 0, 3, 3)
call feedkeys("\<ScrollWheelRight>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 3)
call feedkeys("\<S-ScrollWheelDown>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 14, 2)
execute "normal! \<ScrollWheelDown>\<ScrollWheelDown>"
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 6)
call feedkeys("i\<LeftMouse>X\<Esc>", "x")
echo getline(1, 8)
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 0)
call feedkeys("A\<ScrollWheelDown>Y\<Esc>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call feedkeys("vj", "x")
call nvim_input_mouse('left', 'press', '', 0, 8, 2)
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
nnoremap <F2> <LeftMouse>
call nvim_input_mouse('left', 'press', '', 0, 6, 9)
call feedkeys("\<F2>", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
nmap Q <LeftMouse>
call nvim_input_mouse('left', 'press', '', 0, 10, 0)
call feedkeys("Q", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
nnoremap Q <ScrollWheelDown>
call nvim_input_mouse('left', 'press', '', 0, 13, 20)
call feedkeys("Q", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
nnoremap Q <LeftMouse>
nnoremap W <LeftDrag>
call nvim_input_mouse('left', 'press', '', 0, 1, 1)
call feedkeys("Q", "xt")
call nvim_input_mouse('left', 'drag', '', 0, 5, 5)
call feedkeys("W", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 11, 5)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 7, 5)
call feedkeys("\<LeftDrag>\<LeftRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 5)
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 4, 4)
call feedkeys("3\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 7, 3)
execute "normal! \<LeftMouse>"
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call feedkeys("\<ScrollWheelDown>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 4, 8)
call feedkeys("\<LeftMouse>\<LeftRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 4)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 9, 12)
call feedkeys("\<LeftDrag>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 4)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 6, 1)
call feedkeys("\<LeftDrag>\<LeftRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 6)
call feedkeys("\<LeftMouse>\<LeftDrag>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<2-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<3-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<4-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
set mousemodel=extend
call nvim_input_mouse('left', 'press', '', 0, 2, 2)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'press', '', 0, 8, 9)
call feedkeys("\<RightMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 2)
call feedkeys("v", "x")
call nvim_input_mouse('left', 'press', '', 0, 5, 7)
call feedkeys("\<S-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
set mousemodel=extend
call nvim_input_mouse('left', 'press', '', 0, 4, 14)
call feedkeys("\<S-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
set mousemodel=extend
call nvim_input_mouse('left', 'press', '', 0, 9, 14)
call feedkeys("\<S-RightMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 15, 10)
call feedkeys("\<ScrollWheelDown>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
normal! 30Gzt
call nvim_input_mouse('left', 'press', '', 0, 1, 1)
call feedkeys("\<ScrollWheelUp>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
set nowrap
call nvim_input_mouse('left', 'press', '', 0, 3, 3)
call feedkeys("\<ScrollWheelRight>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 3)
call feedkeys("\<S-ScrollWheelDown>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 14, 2)
execute "normal! \<ScrollWheelDown>\<ScrollWheelDown>"
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 6)
call feedkeys("i\<LeftMouse>X\<Esc>", "x")
echo getline(1, 8)
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 0)
call feedkeys("A\<ScrollWheelDown>Y\<Esc>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call feedkeys("vj", "x")
call nvim_input_mouse('left', 'press', '', 0, 8, 2)
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
nnoremap <F2> <LeftMouse>
call nvim_input_mouse('left', 'press', '', 0, 6, 9)
call feedkeys("\<F2>", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
nmap Q <LeftMouse>
call nvim_input_mouse('left', 'press', '', 0, 10, 0)
call feedkeys("Q", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
nnoremap Q <ScrollWheelDown>
call nvim_input_mouse('left', 'press', '', 0, 13, 20)
call feedkeys("Q", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
nnoremap Q <LeftMouse>
nnoremap W <LeftDrag>
call nvim_input_mouse('left', 'press', '', 0, 1, 1)
call feedkeys("Q", "xt")
call nvim_input_mouse('left', 'drag', '', 0, 5, 5)
call feedkeys("W", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 11, 5)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 7, 5)
call feedkeys("\<LeftDrag>\<LeftRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 5)
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
vsplit
redraw
call nvim_input_mouse('left', 'press', '', 0, 4, 4)
call feedkeys("3\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 7, 3)
execute "normal! \<LeftMouse>"
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call feedkeys("\<ScrollWheelDown>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 4, 8)
call feedkeys("\<LeftMouse>\<LeftRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 4)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 9, 12)
call feedkeys("\<LeftDrag>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 4)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 6, 1)
call feedkeys("\<LeftDrag>\<LeftRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 6)
call feedkeys("\<LeftMouse>\<LeftDrag>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<2-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<3-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<4-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
set mousemodel=extend
call nvim_input_mouse('left', 'press', '', 0, 2, 2)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'press', '', 0, 8, 9)
call feedkeys("\<RightMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 2)
call feedkeys("v", "x")
call nvim_input_mouse('left', 'press', '', 0, 5, 7)
call feedkeys("\<S-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
set mousemodel=extend
call nvim_input_mouse('left', 'press', '', 0, 4, 14)
call feedkeys("\<S-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
set mousemodel=extend
call nvim_input_mouse('left', 'press', '', 0, 9, 14)
call feedkeys("\<S-RightMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 15, 10)
call feedkeys("\<ScrollWheelDown>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
normal! 30Gzt
call nvim_input_mouse('left', 'press', '', 0, 1, 1)
call feedkeys("\<ScrollWheelUp>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
set nowrap
call nvim_input_mouse('left', 'press', '', 0, 3, 3)
call feedkeys("\<ScrollWheelRight>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 3)
call feedkeys("\<S-ScrollWheelDown>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 14, 2)
execute "normal! \<ScrollWheelDown>\<ScrollWheelDown>"
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 6)
call feedkeys("i\<LeftMouse>X\<Esc>", "x")
echo getline(1, 8)
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 0)
call feedkeys("A\<ScrollWheelDown>Y\<Esc>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call feedkeys("vj", "x")
call nvim_input_mouse('left', 'press', '', 0, 8, 2)
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
nnoremap <F2> <LeftMouse>
call nvim_input_mouse('left', 'press', '', 0, 6, 9)
call feedkeys("\<F2>", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
nmap Q <LeftMouse>
call nvim_input_mouse('left', 'press', '', 0, 10, 0)
call feedkeys("Q", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
nnoremap Q <ScrollWheelDown>
call nvim_input_mouse('left', 'press', '', 0, 13, 20)
call feedkeys("Q", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
nnoremap Q <LeftMouse>
nnoremap W <LeftDrag>
call nvim_input_mouse('left', 'press', '', 0, 1, 1)
call feedkeys("Q", "xt")
call nvim_input_mouse('left', 'drag', '', 0, 5, 5)
call feedkeys("W", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 11, 5)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 7, 5)
call feedkeys("\<LeftDrag>\<LeftRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 5)
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set nowrap
normal! 20zl
redraw
call nvim_input_mouse('left', 'press', '', 0, 4, 4)
call feedkeys("3\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 7, 3)
execute "normal! \<LeftMouse>"
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call feedkeys("\<ScrollWheelDown>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 4, 8)
call feedkeys("\<LeftMouse>\<LeftRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 4)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 9, 12)
call feedkeys("\<LeftDrag>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 4)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 6, 1)
call feedkeys("\<LeftDrag>\<LeftRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 6)
call feedkeys("\<LeftMouse>\<LeftDrag>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<2-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<3-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys("\<4-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
set mousemodel=extend
call nvim_input_mouse('left', 'press', '', 0, 2, 2)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'press', '', 0, 8, 9)
call feedkeys("\<RightMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 2)
call feedkeys("v", "x")
call nvim_input_mouse('left', 'press', '', 0, 5, 7)
call feedkeys("\<S-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
set mousemodel=extend
call nvim_input_mouse('left', 'press', '', 0, 4, 14)
call feedkeys("\<S-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
set mousemodel=extend
call nvim_input_mouse('left', 'press', '', 0, 9, 14)
call feedkeys("\<S-RightMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 15, 10)
call feedkeys("\<ScrollWheelDown>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
normal! 30Gzt
call nvim_input_mouse('left', 'press', '', 0, 1, 1)
call feedkeys("\<ScrollWheelUp>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
set nowrap
call nvim_input_mouse('left', 'press', '', 0, 3, 3)
call feedkeys("\<ScrollWheelRight>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 3)
call feedkeys("\<S-ScrollWheelDown>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 14, 2)
execute "normal! \<ScrollWheelDown>\<ScrollWheelDown>"
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 6)
call feedkeys("i\<LeftMouse>X\<Esc>", "x")
echo getline(1, 8)
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 0)
call feedkeys("A\<ScrollWheelDown>Y\<Esc>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call feedkeys("vj", "x")
call nvim_input_mouse('left', 'press', '', 0, 8, 2)
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
nnoremap <F2> <LeftMouse>
call nvim_input_mouse('left', 'press', '', 0, 6, 9)
call feedkeys("\<F2>", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
nmap Q <LeftMouse>
call nvim_input_mouse('left', 'press', '', 0, 10, 0)
call feedkeys("Q", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
nnoremap Q <ScrollWheelDown>
call nvim_input_mouse('left', 'press', '', 0, 13, 20)
call feedkeys("Q", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
nnoremap Q <LeftMouse>
nnoremap W <LeftDrag>
call nvim_input_mouse('left', 'press', '', 0, 1, 1)
call feedkeys("Q", "xt")
call nvim_input_mouse('left', 'drag', '', 0, 5, 5)
call feedkeys("W", "xt")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 11, 5)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 7, 5)
call feedkeys("\<LeftDrag>\<LeftRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 5)
call feedkeys("\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
set number
split
wincmd j
redraw
call nvim_input_mouse('left', 'press', '', 0, 4, 4)
call feedkeys("3\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
