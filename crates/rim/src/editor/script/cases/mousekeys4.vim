call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<LeftMouse>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 70)
call feedkeys(":let g:c = 'abc'\<Left>\<Left>\<LeftMouse>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<RightMouse>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<LeftDrag>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<LeftRelease>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 23, 16)
call feedkeys("\<LeftDrag>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<LeftMouse>\<LeftRelease>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 23, 16)
call feedkeys("\<LeftDrag>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys(":let g:c = 'abcdef'\<LeftMouse>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<ScrollWheelUp>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<X1Mouse>\<X2Mouse>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<MouseMove>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<MiddleDrag>\<MiddleRelease>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 3)
call feedkeys("/alpha\<LeftMouse>x\<CR>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 3)
call feedkeys(":echo 'abc'\<LeftMouse>\<CR>", "x")
echon "z"
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 3)
call feedkeys("abcd\<LeftMouse>X\<CR>")
let g:c = inputsecret("> ")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 6)
call feedkeys("\u3042\u3044\u3046\<LeftMouse>X\<CR>")
let g:c = input(">")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<X1Mouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<X2Mouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<X1Mouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 8, 3)
call feedkeys("\<X1Drag>\<X1Release>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
normal! 40G
normal! 10G
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<X1Mouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call feedkeys("vj", "x")
call nvim_input_mouse('left', 'press', '', 0, 8, 2)
call feedkeys("\<X2Mouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('x1', 'press', '', 0, 5, 10)
let g:c = keytrans(getcharstr())
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('x2', 'press', '', 0, 5, 10)
call nvim_input_mouse('x2', 'drag', '', 0, 8, 3)
call nvim_input_mouse('x2', 'release', '', 0, 8, 3)
let g:c = keytrans(getcharstr() .. getcharstr() .. getcharstr())
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('x1', 'up', '', 0, 5, 10)
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('x1', 'press', '', 0, 5, 10)
call nvim_input_mouse('x1', 'release', '', 0, 5, 10)
call nvim_input_mouse('x1', 'press', '', 0, 5, 10)
let g:c = keytrans(getcharstr() .. getcharstr() .. getcharstr())
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("i\<X1Mouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<MouseMove>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("i\<MouseMove>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call feedkeys("vj", "x")
call nvim_input_mouse('left', 'press', '', 0, 8, 2)
call feedkeys("\<MouseMove>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("d\<MouseMove>j", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
set mousemoveevent
nnoremap <MouseMove> <Cmd>let g:c = "moved"<CR>
let g:c = ""
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<MouseMove>", "xt")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("d\<LeftMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
normal! 2G
call nvim_input_mouse('left', 'press', '', 0, 8, 3)
call feedkeys("d\<LeftMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 6)
call feedkeys("y\<LeftMouse>", "x")
echo getreg('"') getregtype('"')
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
normal! 0
call nvim_input_mouse('left', 'press', '', 0, 0, 8)
call feedkeys("c\<LeftMouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("d\<LeftMouse>\<LeftRelease>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("d\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 7, 4)
call feedkeys("\<LeftDrag>\<LeftRelease>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("d\<2-LeftMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("d\<RightMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("d\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("d\<ScrollWheelDown>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("dv\<LeftMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 15, 10)
call feedkeys("d\<LeftMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<MiddleDrag>\<MiddleRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ\n"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ"
call nvim_input_mouse('left', 'press', '', 0, 5, 70)
call feedkeys("\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ\n"
normal! 60Gzb
call nvim_input_mouse('left', 'press', '', 0, 22, 10)
call feedkeys("\<MiddleMouse>", "x")
echo getline(58, "$")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
4,$delete
let g:loaded_clipboard_provider = 1
let @" = "QQ\n"
normal! gg
call nvim_input_mouse('left', 'press', '', 0, 10, 3)
call feedkeys("\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
4,$delete
let g:loaded_clipboard_provider = 1
let @" = "QQ"
normal! gg
call nvim_input_mouse('left', 'press', '', 0, 10, 3)
call feedkeys("\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
4,$delete
normal! gg
call nvim_input_mouse('left', 'press', '', 0, 10, 3)
call feedkeys("\<LeftMouse>x", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
let @a = "QQ"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\"a3\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
let @a = "QQ"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\"a\<MiddleMouse>j.", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
let @a = "QQ\n"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\"a\<C-MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("i\<MiddleMouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ\n"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("i\<MiddleMouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("i\<MiddleMouse>X\<Esc>j.", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
let @a = "QQ"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("i\<C-O>\"a\<MiddleMouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("R\<MiddleMouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ"
normal! 6G4|
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("gh\<S-Right>\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
set selectmode=mouse
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>", "x")
call feedkeys("X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
set selectmode=mouse
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 5, 16)
call feedkeys("\<LeftDrag>\<LeftRelease>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
set selectmode=mouse
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<2-LeftMouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
set selectmode=mouse
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<3-LeftMouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
set selectmode=mouse
normal! 6G4|
call nvim_input_mouse('left', 'press', '', 0, 5, 20)
call feedkeys("gh\<RightMouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
normal! 6G4|
call nvim_input_mouse('left', 'press', '', 0, 8, 3)
call feedkeys("gh\<S-Right>\<LeftMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
normal! 6G4|
call nvim_input_mouse('left', 'press', '', 0, 8, 3)
call feedkeys("gh\<S-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
normal! 6G4|
call nvim_input_mouse('left', 'press', '', 0, 8, 3)
call feedkeys("gh\<S-Right>\<X1Mouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
set mousemoveevent
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<MouseMove>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
set mousemoveevent
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("i\<MouseMove>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
set mousemoveevent
call feedkeys("vj", "x")
call nvim_input_mouse('left', 'press', '', 0, 8, 2)
call feedkeys("\<MouseMove>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
set mousemoveevent
inoremap <MouseMove> <Cmd>let g:c = "moved"<CR>
let g:c = ""
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("i\<MouseMove>\<Esc>", "xt")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
set mousemoveevent
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<MouseMove>")
let g:c = keytrans(getcharstr())
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
normal! ifoo
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("a\<Esc>\".\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
let g:loaded_clipboard_provider = 1
let @a = "zz"
call feedkeys("v", "x")
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\"a\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<C-RightMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<C-MiddleMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<LeftMouse>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 70)
call feedkeys(":let g:c = 'abc'\<Left>\<Left>\<LeftMouse>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<RightMouse>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<LeftDrag>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<LeftRelease>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 23, 16)
call feedkeys("\<LeftDrag>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<LeftMouse>\<LeftRelease>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 23, 16)
call feedkeys("\<LeftDrag>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 14)
call feedkeys(":let g:c = 'abcdef'\<LeftMouse>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<ScrollWheelUp>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<X1Mouse>\<X2Mouse>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<MouseMove>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 14)
call feedkeys(":let g:c = 'abcdef'\<MiddleDrag>\<MiddleRelease>X\<CR>", "x")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 3)
call feedkeys("/alpha\<LeftMouse>x\<CR>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 3)
call feedkeys(":echo 'abc'\<LeftMouse>\<CR>", "x")
echon "z"
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 3)
call feedkeys("abcd\<LeftMouse>X\<CR>")
let g:c = inputsecret("> ")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 23, 6)
call feedkeys("\u3042\u3044\u3046\<LeftMouse>X\<CR>")
let g:c = input(">")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<X1Mouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<X2Mouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<X1Mouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 8, 3)
call feedkeys("\<X1Drag>\<X1Release>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
normal! 40G
normal! 10G
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<X1Mouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call feedkeys("vj", "x")
call nvim_input_mouse('left', 'press', '', 0, 8, 2)
call feedkeys("\<X2Mouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('x1', 'press', '', 0, 5, 10)
let g:c = keytrans(getcharstr())
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('x2', 'press', '', 0, 5, 10)
call nvim_input_mouse('x2', 'drag', '', 0, 8, 3)
call nvim_input_mouse('x2', 'release', '', 0, 8, 3)
let g:c = keytrans(getcharstr() .. getcharstr() .. getcharstr())
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('x1', 'up', '', 0, 5, 10)
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('x1', 'press', '', 0, 5, 10)
call nvim_input_mouse('x1', 'release', '', 0, 5, 10)
call nvim_input_mouse('x1', 'press', '', 0, 5, 10)
let g:c = keytrans(getcharstr() .. getcharstr() .. getcharstr())
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("i\<X1Mouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<MouseMove>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("i\<MouseMove>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call feedkeys("vj", "x")
call nvim_input_mouse('left', 'press', '', 0, 8, 2)
call feedkeys("\<MouseMove>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("d\<MouseMove>j", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
set mousemoveevent
nnoremap <MouseMove> <Cmd>let g:c = "moved"<CR>
let g:c = ""
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<MouseMove>", "xt")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("d\<LeftMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
normal! 2G
call nvim_input_mouse('left', 'press', '', 0, 8, 3)
call feedkeys("d\<LeftMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 3, 6)
call feedkeys("y\<LeftMouse>", "x")
echo getreg('"') getregtype('"')
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
normal! 0
call nvim_input_mouse('left', 'press', '', 0, 0, 8)
call feedkeys("c\<LeftMouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("d\<LeftMouse>\<LeftRelease>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("d\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 7, 4)
call feedkeys("\<LeftDrag>\<LeftRelease>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("d\<2-LeftMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("d\<RightMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("d\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("d\<ScrollWheelDown>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("dv\<LeftMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 15, 10)
call feedkeys("d\<LeftMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<MiddleDrag>\<MiddleRelease>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ\n"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ"
call nvim_input_mouse('left', 'press', '', 0, 5, 70)
call feedkeys("\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ\n"
normal! 60Gzb
call nvim_input_mouse('left', 'press', '', 0, 22, 10)
call feedkeys("\<MiddleMouse>", "x")
echo getline(58, "$")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
4,$delete
let g:loaded_clipboard_provider = 1
let @" = "QQ\n"
normal! gg
call nvim_input_mouse('left', 'press', '', 0, 10, 3)
call feedkeys("\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
4,$delete
let g:loaded_clipboard_provider = 1
let @" = "QQ"
normal! gg
call nvim_input_mouse('left', 'press', '', 0, 10, 3)
call feedkeys("\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
4,$delete
normal! gg
call nvim_input_mouse('left', 'press', '', 0, 10, 3)
call feedkeys("\<LeftMouse>x", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
let @a = "QQ"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\"a3\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
let @a = "QQ"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\"a\<MiddleMouse>j.", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
let @a = "QQ\n"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\"a\<C-MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("i\<MiddleMouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ\n"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("i\<MiddleMouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("i\<MiddleMouse>X\<Esc>j.", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
let @a = "QQ"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("i\<C-O>\"a\<MiddleMouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ"
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("R\<MiddleMouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
let g:loaded_clipboard_provider = 1
let @" = "QQ"
normal! 6G4|
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("gh\<S-Right>\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
set selectmode=mouse
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>", "x")
call feedkeys("X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
set selectmode=mouse
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>", "x")
call nvim_input_mouse('left', 'drag', '', 0, 5, 16)
call feedkeys("\<LeftDrag>\<LeftRelease>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
set selectmode=mouse
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<2-LeftMouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
set selectmode=mouse
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<3-LeftMouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
set selectmode=mouse
normal! 6G4|
call nvim_input_mouse('left', 'press', '', 0, 5, 20)
call feedkeys("gh\<RightMouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
normal! 6G4|
call nvim_input_mouse('left', 'press', '', 0, 8, 3)
call feedkeys("gh\<S-Right>\<LeftMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
normal! 6G4|
call nvim_input_mouse('left', 'press', '', 0, 8, 3)
call feedkeys("gh\<S-LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
normal! 6G4|
call nvim_input_mouse('left', 'press', '', 0, 8, 3)
call feedkeys("gh\<S-Right>\<X1Mouse>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
set mousemoveevent
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<MouseMove>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
set mousemoveevent
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("i\<MouseMove>X\<Esc>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
set mousemoveevent
call feedkeys("vj", "x")
call nvim_input_mouse('left', 'press', '', 0, 8, 2)
call feedkeys("\<MouseMove>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
set mousemoveevent
inoremap <MouseMove> <Cmd>let g:c = "moved"<CR>
let g:c = ""
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("i\<MouseMove>\<Esc>", "xt")
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
set mousemoveevent
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<MouseMove>")
let g:c = keytrans(getcharstr())
echo g:c
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
normal! ifoo
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("a\<Esc>\".\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
let g:loaded_clipboard_provider = 1
let @a = "zz"
call feedkeys("v", "x")
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\"a\<MiddleMouse>", "x")
echo getline(1, 8)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<C-RightMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<C-MiddleMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
