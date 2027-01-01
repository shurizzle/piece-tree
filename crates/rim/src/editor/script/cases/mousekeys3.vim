call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("f\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("2t\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("r\<LeftMouse>", "x")
echo getline(1, 3)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("3r\<RightMouse>", "x")
echo getline(1, 3)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("m\<LeftMouse>", "x")
echo getmarklist(bufnr())
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("'\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("q\<LeftMouse>", "x")
echo reg_recording()
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("@\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys(""\<LeftMouse>yy", "x")
echo getreg('"')
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("z\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<C-W>\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys(":let g:c = "\<C-V>\<LeftMouse>"\<CR>", "x")
echo keytrans(g:c) strtrans(g:c)
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call feedkeys("\<ScrollWheelDown>2\<CR>")
echo inputlist(["a", "b", "c"])
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>n")
echo confirm("q?", "&Yes\n&No")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
echo v:useractive
call nvim_input("")
echo v:useractive
call nvim_input_mouse('left', 'press', '', 0, 1, 1)
echo v:useractive
call nvim_input("x")
echo v:useractive > 0 type(v:useractive)
try
let v:useractive = 1
catch
echo v:exception
endtry
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
au BufNew * throw "x"
try
split Xfoo
catch
echo v:exception
endtry
au! BufNew
echo winnr("$") bufname()
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
redraw
au BufNew * throw "x"
try
new Xfoo
catch
echo v:exception
endtry
au! BufNew
echo winnr("$") bufname()
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("f\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("2t\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("r\<LeftMouse>", "x")
echo getline(1, 3)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("3r\<RightMouse>", "x")
echo getline(1, 3)->map("strtrans(v:val)")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("m\<LeftMouse>", "x")
echo getmarklist(bufnr())
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("'\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("q\<LeftMouse>", "x")
echo reg_recording()
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("@\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys(""\<LeftMouse>yy", "x")
echo getreg('"')
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("z\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<C-W>\<LeftMouse>", "x")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys(":let g:c = "\<C-V>\<LeftMouse>"\<CR>", "x")
echo keytrans(g:c) strtrans(g:c)
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call feedkeys("\<ScrollWheelDown>2\<CR>")
echo inputlist(["a", "b", "c"])
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
call nvim_input_mouse('left', 'press', '', 0, 5, 10)
call feedkeys("\<LeftMouse>n")
echo confirm("q?", "&Yes\n&No")
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
echo v:useractive
call nvim_input("")
echo v:useractive
call nvim_input_mouse('left', 'press', '', 0, 1, 1)
echo v:useractive
call nvim_input("x")
echo v:useractive > 0 type(v:useractive)
try
let v:useractive = 1
catch
echo v:exception
endtry
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
au BufNew * throw "x"
try
split Xfoo
catch
echo v:exception
endtry
au! BufNew
echo winnr("$") bufname()
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
"---
call setline(1, map(range(1, 60), "\"line \" . v:val . \" alpha beta gamma \" . repeat(\"z\", v:val % 50)"))
split
redraw
au BufNew * throw "x"
try
new Xfoo
catch
echo v:exception
endtry
au! BufNew
echo winnr("$") bufname()
echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col
