set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai ts=4
set noai et sw=4
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
setlocal noai
set noai
set noai cin fo+=ro
set ft=c
call cursor(2, 1)
silent call feedkeys("onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<Esc>.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai tw=10
setlocal noai
call cursor(2, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai
set noai ts=4
set noai tw=12 fo+=a
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("i\<CR>y\<Esc>Onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai
set noai
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set ai
setlocal noai
call cursor(1, 1)
silent call feedkeys(":1append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai et sw=4
set ft=c
call cursor(1, 1)
silent call feedkeys("wwi \<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai
set ai!
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set ai!
set noai tw=10
set ft=c
call cursor(1, 1)
silent call feedkeys("Rab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set ai!
set ai
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys(":1insert!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai tw=10
set noai et sw=4
set ai fo+=ro
call cursor(2, 1)
silent call feedkeys(":$append!\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai
set noai tw=10
set noai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("gqj$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai
set ai fo+=ro
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("o  \<C-U>y\<Esc>ox\<Esc>.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai bs=indent,eol,start
set ai
set noai fo+=ro
call cursor(1, 1)
silent call feedkeys("Onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
setlocal noai
set ai!
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai
set noai et sw=4
call cursor(3, 1)
silent call feedkeys("Onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
setglobal noai
set noai bs=indent,eol,start
set ft=c
call cursor(1, 1)
silent call feedkeys("A \<Esc>Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set ai
set noai et sw=4
call cursor(1, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai
set ai!
set ft=c
call cursor(1, 1)
silent call feedkeys("gR\<CR>\<Esc>onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set ai
set ai
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>gqq", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai
set noai ts=4
set ft=c
call cursor(1, 1)
silent call feedkeys(":1append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai tw=10
set ai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys(":1,2change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai ts=4
set noai
call cursor(2, 1)
silent call feedkeys("wi\<CR>\<Esc>$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai tw=10
set ai!
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai et sw=4
setglobal noai
call cursor(2, 1)
silent call feedkeys("wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
setlocal noai
set noai
call cursor(2, 1)
silent call feedkeys("A \<Esc>i\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
setlocal noai
set noai tw=10
set noai cin fo+=ro
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai et sw=4
set noai
set ai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set ai tw=10
set noai ts=4
call cursor(1, 1)
silent call feedkeys(":1change!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai
set noai bs=indent,eol,start
set noai fo+=ro
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>j.ox\<Esc>.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai tw=10
set noai
call cursor(1, 1)
silent call feedkeys("Sx\<Esc>wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai
set ai tw=10
set ft=c
call cursor(2, 1)
silent call feedkeys("ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai
set noai
call cursor(1, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai
call cursor(1, 1)
silent call feedkeys("i\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai
call cursor(1, 1)
silent call feedkeys(":1change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai tw=10
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys("ox\<Esc>.0i\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai bs=indent,eol,start
set noai ts=4
call cursor(2, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>3onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai ts=4
set noai ts=4
set noai fo+=ro
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>j.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai ts=4
set ai!
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>j.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai!
set ai!
set noai fo+=ro
call cursor(2, 1)
silent call feedkeys("ox\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai tw=10
set ft=c
call cursor(1, 1)
silent call feedkeys(":$append!\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai tw=10
set noai cin fo+=ro
set ft=c
call cursor(3, 1)
silent call feedkeys("cc\<Esc>A\<CR>\<C-D>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
setlocal noai
set noai bs=indent,eol,start
set ai fo+=ro
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>j.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai tw=10
set noai ts=4
call cursor(3, 1)
silent call feedkeys("A\<CR>\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai
setglobal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai bs=indent,eol,start
set ai
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys(":append\<CR>\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai
set noai
call cursor(1, 1)
silent call feedkeys(":1change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai ts=4
set ai tw=10
call cursor(1, 1)
silent call feedkeys(":1change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai ts=4
set noai tw=10
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ccx\<Esc>A\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set ai tw=10
set noai et sw=4
set noai tw=12 fo+=a
call cursor(2, 1)
silent call feedkeys("onew\<Esc>A\<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai
set ai!
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-D>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
setglobal noai
set ai
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-D>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
setglobal noai
setlocal noai
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys(":1insert!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai bs=indent,eol,start
setglobal noai
call cursor(1, 1)
silent call feedkeys(":1insert!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai et sw=4
set ai
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys(":append\<CR>\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
setglobal noai
set noai
call cursor(2, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>cc\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai tw=10
set noai tw=12 fo+=a
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("gR\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai
setlocal noai
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai ts=4
set noai tw=10
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-T>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai tw=10
set noai tw=10
set noai fo+=ro
call cursor(1, 1)
silent call feedkeys("gqjox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
setlocal noai
set ai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("wwi \<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
setglobal noai
set ft=c
call cursor(1, 1)
silent call feedkeys(":0append\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai bs=indent,eol,start
set noai et sw=4
set noai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("2ccx\<Esc>A\<CR>x\<Esc>Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai bs=indent,eol,start
set ai
set noai fo+=ro
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("cc\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai et sw=4
set noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(3, 1)
silent call feedkeys("ox\<Esc>.Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai bs=indent,eol,start
set noai
set noai tw=12 fo+=a
call cursor(2, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai
set noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(3, 1)
silent call feedkeys(":append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
setlocal noai
setlocal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":1append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai ts=4
set noai
call cursor(1, 1)
silent call feedkeys("Sx\<Esc>i\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai et sw=4
set noai tw=10
call cursor(1, 1)
silent call feedkeys("Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set ai tw=10
set noai tw=10
call cursor(1, 1)
silent call feedkeys("ccx\<Esc>gqq", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set ai
set noai ts=4
set ai fo+=ro
call cursor(2, 1)
silent call feedkeys("i\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai
set ai tw=10
call cursor(2, 1)
silent call feedkeys("A\<CR>\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set ai tw=10
set noai bs=indent,eol,start
call cursor(2, 1)
silent call feedkeys("wwwiOne two three four\<Esc>ox\<Esc>.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai et sw=4
setglobal noai
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys(":1insert!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
setglobal noai
set ai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>\<Esc>u", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai
set ai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai
set noai tw=10
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>j.$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set ai
setlocal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(3, 1)
silent call feedkeys("A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai bs=indent,eol,start
set noai
call cursor(2, 1)
silent call feedkeys("Rab\<CR>cd\<Esc>Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai et sw=4
set noai ts=4
set ft=c
call cursor(1, 1)
silent call feedkeys("onew\<Esc>gR\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai et sw=4
set noai ts=4
call cursor(1, 1)
silent call feedkeys("2ccx\<Esc>A\<CR>x\<Esc>Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set ai tw=10
set ai!
call cursor(2, 1)
silent call feedkeys("gqj", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai bs=indent,eol,start
set ai
set ft=c
call cursor(1, 1)
silent call feedkeys("gqj", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
setglobal noai
set ai
set ai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-D>x\<Esc>A\<CR>\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai
setlocal noai
call cursor(2, 1)
silent call feedkeys("wi\<CR>\<Esc>Rab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai
set noai et sw=4
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ox\<Esc>.ox\<Esc>.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set ai tw=10
call cursor(2, 1)
silent call feedkeys("wwi \<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai
set ai!
set ai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ox\<Esc>.A\<CR>x\<Esc>j.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai
set noai tw=10
set ft=c
call cursor(1, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai tw=10
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys("Onew\<Esc>ox\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai
set ai tw=10
set noai fo+=ro
call cursor(1, 1)
silent call feedkeys(":insert\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
setlocal noai
set ai!
set ai cin
set ft=c
call cursor(3, 1)
silent call feedkeys("i\<CR>y\<Esc>Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set ai tw=10
set ai!
call cursor(1, 1)
silent call feedkeys("gR\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai
setlocal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("o  \<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai ts=4
set noai bs=indent,eol,start
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("gR\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
setglobal noai
setlocal noai
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai tw=10
set ai
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys(":append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai tw=10
set noai bs=indent,eol,start
set noai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("Rab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai ts=4
set noai
call cursor(1, 1)
silent call feedkeys("onew\<Esc>wi\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai bs=indent,eol,start
setglobal noai
call cursor(1, 1)
silent call feedkeys("Rab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set ai tw=10
set noai et sw=4
set noai fo+=ro
call cursor(2, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
setlocal noai
set noai ts=4
set ai fo+=ro
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>\<Esc>u", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai tw=10
set ai tw=10
set noai tw=12 fo+=a
set ft=c
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai et sw=4
set ai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("o\<Esc>Rab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai
set ai
set ft=c
call cursor(1, 1)
silent call feedkeys(":1,2change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai
set noai
call cursor(2, 1)
silent call feedkeys(":append\<CR>\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
setlocal noai
set ai tw=10
call cursor(1, 1)
silent call feedkeys(":change\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai
set ft=c
call cursor(2, 1)
silent call feedkeys("A\<CR>x\<Esc>Sx\<Esc>A\<CR>\<Esc>u", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set ai tw=10
call cursor(2, 1)
silent call feedkeys("gqj", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set ai!
set noai tw=10
call cursor(2, 1)
silent call feedkeys("wwi \<CR>x\<Esc>A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai tw=10
set ai
call cursor(1, 1)
silent call feedkeys("A \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
setlocal noai
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys("i\<CR>y\<Esc>A\<CR>x\<Esc>Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai et sw=4
set noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>j.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set ai tw=10
set ai!
call cursor(2, 1)
silent call feedkeys("A\<CR>\<Esc>uo\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai tw=10
set noai bs=indent,eol,start
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(3, 1)
silent call feedkeys("A\<CR>x\<Esc>j.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai et sw=4
set noai cin fo+=ro
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":1change!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai ts=4
set ai!
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("A \<Esc>3onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai et sw=4
set noai
call cursor(1, 1)
silent call feedkeys(":append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
setglobal noai
setglobal noai
set ft=c
call cursor(3, 1)
silent call feedkeys("A\<CR>x\<Esc>j.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai
call cursor(2, 1)
silent call feedkeys("Rab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai!
set ai
set ai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-D>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
setlocal noai
setglobal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai
set ai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai tw=10
setlocal noai
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
setlocal noai
set noai bs=indent,eol,start
set ft=c
call cursor(1, 1)
silent call feedkeys("onew\<Esc>A\<CR>\<C-T>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai
set ai
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-D>x\<Esc>ox\<Esc>.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai
set noai tw=10
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>Sx\<Esc>$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai ts=4
set noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>\<Esc>u", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai
setglobal noai
set noai tw=12 fo+=a
call cursor(2, 1)
silent call feedkeys("i\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai
set noai tw=10
call cursor(1, 1)
silent call feedkeys(":change\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai bs=indent,eol,start
setglobal noai
call cursor(1, 1)
silent call feedkeys(":1change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set ai!
setlocal noai
set noai fo+=ro
call cursor(2, 1)
silent call feedkeys(":change\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
setglobal noai
set noai bs=indent,eol,start
set noai tw=12 fo+=a
set ft=c
call cursor(1, 1)
silent call feedkeys(":1change!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai bs=indent,eol,start
set noai fo+=ro
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A one two three four five\<Esc>i\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai tw=10
set noai bs=indent,eol,start
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":0append\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai et sw=4
set ai
call cursor(1, 1)
silent call feedkeys(":change\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set ai tw=10
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>gR\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>gqq", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai et sw=4
set noai et sw=4
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys(":change\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-D>x\<Esc>wi\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set ai tw=10
set noai bs=indent,eol,start
set noai tw=12 fo+=a
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":0append\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
setglobal noai
call cursor(1, 1)
silent call feedkeys("3onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai tw=10
set noai
set ft=c
call cursor(1, 1)
silent call feedkeys(":insert\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai!
set noai et sw=4
set ft=c
call cursor(1, 1)
silent call feedkeys("gR\<CR>\<Esc>2ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
setlocal noai
set noai ts=4
call cursor(2, 1)
silent call feedkeys(":insert\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
setglobal noai
set noai tw=10
set noai tw=12 fo+=a
call cursor(2, 1)
silent call feedkeys("i\<CR>y\<Esc>A\<CR>x\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai bs=indent,eol,start
setglobal noai
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set ai!
set noai et sw=4
set noai fo+=ro
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":change\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai et sw=4
set noai
call cursor(3, 1)
silent call feedkeys("2ccx\<Esc>gqj", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
setlocal noai
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys(":1append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
setlocal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("Onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
setglobal noai
setglobal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("Rab\<CR>cd\<Esc>Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai tw=10
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai et sw=4
set noai et sw=4
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("3onew\<Esc>A\<CR>\<C-T>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai et sw=4
set noai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("ox\<Esc>.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai ts=4
set ai!
set ai fo+=ro
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
setglobal noai
call cursor(1, 1)
silent call feedkeys("o\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai tw=10
set noai bs=indent,eol,start
call cursor(2, 1)
silent call feedkeys("A\<CR>x\<Esc>Sx\<Esc>A\<CR>x\<Esc>Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
setglobal noai
set noai bs=indent,eol,start
set ai fo+=ro
call cursor(1, 1)
silent call feedkeys("cc\<Esc>wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai tw=10
set noai et sw=4
set ai fo+=ro
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-D>x\<Esc>wi\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai bs=indent,eol,start
set ai tw=10
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>\<Esc>u", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai tw=10
set ai!
set ft=c
call cursor(2, 1)
silent call feedkeys("ox\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai tw=10
set ai tw=10
set noai cin fo+=ro
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set ai!
setlocal noai
call cursor(1, 1)
silent call feedkeys(":1append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai
setlocal noai
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>j.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai
setglobal noai
set noai fo+=ro
call cursor(2, 1)
silent call feedkeys(":1,2change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai
set noai tw=10
call cursor(1, 1)
silent call feedkeys("0i\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai et sw=4
set ai!
set ai cin
set ft=c
call cursor(2, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
setlocal noai
setglobal noai
set noai fo+=ro
call cursor(1, 1)
silent call feedkeys(":append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set ai tw=10
set ai
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("gqjA\<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
setglobal noai
set noai ts=4
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>Sx\<Esc>wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai bs=indent,eol,start
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("0i\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set ai
set noai ts=4
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys(":1change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys("wi\<CR>\<Esc>wwi \<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai tw=10
set noai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("Rab\<CR>\<Esc>wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
setlocal noai
setlocal noai
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("O\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai bs=indent,eol,start
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("2ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
setglobal noai
set noai
set ft=c
call cursor(2, 1)
silent call feedkeys(":1change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("A\<CR>\<C-T>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai bs=indent,eol,start
set noai
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<Esc>.onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai bs=indent,eol,start
set ai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("A\<CR>\<C-D>x\<Esc>A\<CR>\<Esc>u", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set ai
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys("gR\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai ts=4
set noai tw=10
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("A \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai ts=4
set noai et sw=4
call cursor(1, 1)
silent call feedkeys("A\<CR>\<Esc>Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai
set noai
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-D>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
setlocal noai
set ai
set noai tw=12 fo+=a
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai et sw=4
setlocal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("A\<CR>x\<Esc>Sx\<Esc>i\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai ts=4
set ft=c
call cursor(2, 1)
silent call feedkeys(":1insert!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
setglobal noai
set noai
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":append\<CR>\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai et sw=4
set noai et sw=4
set noai cin fo+=ro
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("0i\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai!
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai
set noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>3onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai
call cursor(2, 1)
silent call feedkeys("2ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set ai tw=10
setlocal noai
call cursor(1, 1)
silent call feedkeys(":1append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
setglobal noai
set noai ts=4
call cursor(1, 1)
silent call feedkeys(":insert\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set ai tw=10
set ai tw=10
call cursor(1, 1)
silent call feedkeys("i\<CR>y\<Esc>Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
setglobal noai
setlocal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
setglobal noai
set noai
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>j.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai et sw=4
set noai
set ai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("Onew\<Esc>2ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai
setglobal noai
set ai fo+=ro
call cursor(1, 1)
silent call feedkeys("wi\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai
set ai tw=10
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ox\<Esc>.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai
set noai et sw=4
set ft=c
call cursor(1, 1)
silent call feedkeys(":append\<CR>\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai bs=indent,eol,start
setlocal noai
call cursor(1, 1)
silent call feedkeys("Onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
setglobal noai
set noai fo+=ro
call cursor(1, 1)
silent call feedkeys("3onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai tw=10
set ai
set noai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("o  \<C-U>y\<Esc>gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai
set noai tw=10
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys(":1append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai
set ai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("wwi \<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai
set noai
set ft=c
call cursor(1, 1)
silent call feedkeys(":1change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set ai!
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>A\<CR>x\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai ts=4
set ai
call cursor(1, 1)
silent call feedkeys("A\<CR>\<Esc>u", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai
set ai!
call cursor(1, 1)
silent call feedkeys("gqjgR\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set ai tw=10
set ai!
set ft=c
call cursor(3, 1)
silent call feedkeys(":1change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai ts=4
setglobal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":1insert!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai
set noai ts=4
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
setglobal noai
set noai
call cursor(1, 1)
silent call feedkeys(":1,2change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
setglobal noai
set noai
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
setlocal noai
set ai!
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":0append\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
setglobal noai
call cursor(2, 1)
silent call feedkeys(":1change!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai!
set noai tw=10
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>j.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai bs=indent,eol,start
set noai et sw=4
call cursor(1, 1)
silent call feedkeys(":1append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai tw=10
set noai
call cursor(1, 1)
silent call feedkeys("cc\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set ai tw=10
set noai ts=4
call cursor(3, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set ai!
setglobal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai
set ai tw=10
call cursor(1, 1)
silent call feedkeys("ccx\<Esc>0i\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai tw=10
setglobal noai
set ai cin
set ft=c
call cursor(2, 1)
silent call feedkeys("wwwiOne two three four\<Esc>A\<CR>\<Esc>u", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai et sw=4
setglobal noai
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-U>q\<Esc>$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai bs=indent,eol,start
set ai!
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set ai
set noai ts=4
set noai fo+=ro
call cursor(1, 1)
silent call feedkeys(":$append!\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set ai
set ai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("Rab\<CR>cd\<Esc>A\<CR>\<C-T>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai et sw=4
setglobal noai
set ft=c
call cursor(1, 1)
silent call feedkeys("cc\<Esc>o\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai tw=10
set noai
call cursor(2, 1)
silent call feedkeys(":insert\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai bs=indent,eol,start
setlocal noai
set ai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>0i\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
setlocal noai
set noai et sw=4
set noai tw=12 fo+=a
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>j.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai tw=10
set ai
call cursor(2, 1)
silent call feedkeys("Rab\<CR>\<Esc>A\<CR>x\<Esc>j.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai et sw=4
set noai et sw=4
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(3, 1)
silent call feedkeys("A\<CR>\<C-U>q\<Esc>i\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai
set noai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":1,2change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai
setglobal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":change\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai
set ai tw=10
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai bs=indent,eol,start
setglobal noai
call cursor(1, 1)
silent call feedkeys("ox\<CR>y\<Esc>$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai ts=4
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai ts=4
set noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("o\<Esc>$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("O\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai ts=4
set noai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":0append\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai
set ai!
call cursor(1, 1)
silent call feedkeys("ox\<Esc>.Rab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai tw=10
setglobal noai
call cursor(1, 1)
silent call feedkeys(":0append\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai et sw=4
set noai et sw=4
set ai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("A\<CR>\<Esc>uOnew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
setlocal noai
set noai
set ai fo+=ro
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai
set noai et sw=4
set noai fo+=ro
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":1append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai
set ai!
call cursor(1, 1)
silent call feedkeys("0i\<CR>\<Esc>i\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":0append\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai et sw=4
set noai
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>ox\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai
set noai bs=indent,eol,start
call cursor(3, 1)
silent call feedkeys("cc\<Esc>ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set ai
set noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys(":1append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai ts=4
set noai ts=4
call cursor(2, 1)
silent call feedkeys("A\<CR>\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai
setlocal noai
call cursor(1, 1)
silent call feedkeys(":1insert!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set ai
setlocal noai
call cursor(1, 1)
silent call feedkeys("gqqA\<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai
set noai et sw=4
set ft=c
call cursor(2, 1)
silent call feedkeys("o\<Esc>A\<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set ai!
set noai bs=indent,eol,start
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("i\<CR>y\<Esc>gqq", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai
setglobal noai
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("gqj$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai bs=indent,eol,start
setglobal noai
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>Rab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai
set ai tw=10
call cursor(1, 1)
silent call feedkeys("o\<Esc>A \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai ts=4
set noai tw=10
call cursor(3, 1)
silent call feedkeys(":append\<CR>\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
setglobal noai
set noai et sw=4
call cursor(1, 1)
silent call feedkeys("wi\<CR>\<Esc>ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai tw=10
set ai tw=10
set ft=c
call cursor(2, 1)
silent call feedkeys(":$append!\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
setlocal noai
set noai ts=4
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai tw=10
set noai ts=4
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("2ccx\<Esc>o  \<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set ai tw=10
set noai ts=4
call cursor(3, 1)
silent call feedkeys("Sx\<Esc>A\<CR>x\<Esc>Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
setlocal noai
set noai
set noai fo+=ro
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("gqjwi\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set ai tw=10
set noai
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("Sx\<Esc>A\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai!
set ai!
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-U>q\<Esc>gR\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
call cursor(1, 1)
silent call feedkeys("2ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai!
setglobal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("Rab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set ai fo+=ro
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>ox\<Esc>.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai
set noai cin fo+=ro
set ft=c
call cursor(2, 1)
silent call feedkeys("o  \<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai tw=10
setglobal noai
set ai cin
set ft=c
call cursor(2, 1)
silent call feedkeys(":1insert!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai ts=4
set ai tw=10
call cursor(2, 1)
silent call feedkeys("cc\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai!
set noai et sw=4
call cursor(1, 1)
silent call feedkeys("onew\<Esc>ox\<Esc>.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai
set noai
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ox\<C-U>\<Esc>A\<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai et sw=4
set ft=c
call cursor(1, 1)
silent call feedkeys("0i\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
setlocal noai
call cursor(1, 1)
silent call feedkeys("wi\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai tw=10
set noai tw=10
set ft=c
call cursor(1, 1)
silent call feedkeys(":1change!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai!
set noai fo+=ro
call cursor(1, 1)
silent call feedkeys("A \<Esc>cc\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
setlocal noai
set noai cin fo+=ro
set ft=c
call cursor(2, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai
set noai bs=indent,eol,start
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys(":change\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai
set noai tw=10
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("0i\<CR>\<Esc>gqq", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai tw=10
set noai ts=4
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-U>q\<Esc>gqq", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai
set ai tw=10
set ai fo+=ro
call cursor(1, 1)
silent call feedkeys("Onew\<Esc>wwi \<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set ai!
setlocal noai
set noai fo+=ro
call cursor(1, 1)
silent call feedkeys("A\<CR>\<Esc>A\<CR>\<C-T>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai!
set noai ts=4
set noai tw=12 fo+=a
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
setglobal noai
set noai ts=4
call cursor(1, 1)
silent call feedkeys("wwi \<CR>x\<Esc>2ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai tw=10
call cursor(1, 1)
silent call feedkeys("A one two three four five\<Esc>A\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
setlocal noai
set ft=c
call cursor(1, 1)
silent call feedkeys("2ccx\<Esc>gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai ts=4
set noai ts=4
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys(":insert\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai
set noai
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("Onew\<Esc>A\<CR>\<C-T>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai bs=indent,eol,start
set noai tw=10
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("A \<Esc>Rab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai et sw=4
set noai bs=indent,eol,start
call cursor(3, 1)
silent call feedkeys("A\<CR>\<C-U>q\<Esc>0i\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai tw=10
set noai tw=10
call cursor(2, 1)
silent call feedkeys("O\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set ai tw=10
set noai
call cursor(1, 1)
silent call feedkeys("gqj", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai
call cursor(3, 1)
silent call feedkeys(":append\<CR>\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai tw=10
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("i\<CR>y\<Esc>ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai bs=indent,eol,start
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>\<Esc>gqq", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai
set noai ts=4
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
setglobal noai
setlocal noai
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-D>x\<Esc>ox\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai ts=4
set noai tw=10
call cursor(1, 1)
silent call feedkeys("Rab\<CR>\<Esc>A\<CR>\<C-D>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai et sw=4
set noai et sw=4
call cursor(1, 1)
silent call feedkeys("3onew\<Esc>wi\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>wi\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai ts=4
set noai
call cursor(1, 1)
silent call feedkeys(":0append\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
setglobal noai
set noai ts=4
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>j.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>j.A\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai bs=indent,eol,start
set noai
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys(":1change!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
setglobal noai
set noai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("3onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai
set noai ts=4
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("o\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
setglobal noai
call cursor(1, 1)
silent call feedkeys("A \<Esc>$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
setglobal noai
set ai tw=10
set noai tw=12 fo+=a
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("gR\<CR>\<Esc>O\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai et sw=4
set ai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai bs=indent,eol,start
set noai
call cursor(1, 1)
silent call feedkeys("A \<Esc>A\<CR>\<C-T>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai!
call cursor(1, 1)
silent call feedkeys(":1insert!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
setglobal noai
set noai ts=4
set ft=c
call cursor(1, 1)
silent call feedkeys(":append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai tw=10
set ai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai
set ai!
call cursor(1, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai
setlocal noai
set noai tw=12 fo+=a
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
setglobal noai
set noai tw=10
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set ai!
set noai
set ai fo+=ro
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>\<Esc>uA\<CR>\<C-D>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set ai!
set ft=c
call cursor(1, 1)
silent call feedkeys("A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set ai!
setlocal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ccx\<Esc>A\<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
setlocal noai
setlocal noai
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>cc\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys("ox\<C-U>\<Esc>A\<CR>\<Esc>u", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
setlocal noai
set ai!
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>A \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set ai!
set noai
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-D>x\<Esc>ox\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
setlocal noai
set noai
call cursor(1, 1)
silent call feedkeys(":append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set ai tw=10
setlocal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("gqj", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai bs=indent,eol,start
set noai et sw=4
call cursor(2, 1)
silent call feedkeys("A \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai ts=4
set ai tw=10
call cursor(1, 1)
silent call feedkeys(":1,2change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set ai tw=10
call cursor(1, 1)
silent call feedkeys("A\<CR>\<Esc>Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai
call cursor(1, 1)
silent call feedkeys("cc\<Esc>A\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai et sw=4
set noai
set ai fo+=ro
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":1,2change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set ai
setglobal noai
call cursor(3, 1)
silent call feedkeys("A\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
setglobal noai
setlocal noai
call cursor(1, 1)
silent call feedkeys(":1change!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai et sw=4
set noai tw=10
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ccx\<Esc>o  \<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai et sw=4
set noai tw=10
call cursor(1, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai bs=indent,eol,start
set ft=c
call cursor(1, 1)
silent call feedkeys("ccx\<Esc>A\<CR>\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai et sw=4
set ai tw=10
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("o\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai
set noai
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai et sw=4
set noai
set ft=c
call cursor(2, 1)
silent call feedkeys("i\<CR>y\<Esc>ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai tw=10
call cursor(1, 1)
silent call feedkeys("gqj", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
setlocal noai
setlocal noai
call cursor(1, 1)
silent call feedkeys("gqq", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai
setglobal noai
set noai fo+=ro
call cursor(1, 1)
silent call feedkeys("Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai ts=4
set noai ts=4
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>Sx\<Esc>Rab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai bs=indent,eol,start
set noai bs=indent,eol,start
set noai tw=12 fo+=a
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":change\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai tw=10
set noai et sw=4
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":1change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai ts=4
set noai tw=10
call cursor(1, 1)
silent call feedkeys("wwi \<CR>x\<Esc>Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set ai tw=10
setlocal noai
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
setglobal noai
set noai tw=10
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("2ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai tw=10
set ai
call cursor(1, 1)
silent call feedkeys("gqjox\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set ai!
setlocal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("cc\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai
set ai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A \<Esc>A \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai ts=4
set ai!
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":append\<CR>\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai
set noai ts=4
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>\<Esc>uo  \<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set ai
set noai et sw=4
call cursor(1, 1)
silent call feedkeys(":1change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai ts=4
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys(":$append!\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai
setlocal noai
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("ccx\<Esc>Rab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai et sw=4
set ft=c
call cursor(1, 1)
silent call feedkeys("wwi \<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai ts=4
set ai tw=10
set noai fo+=ro
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys(":$append!\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai
set noai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("o\<Esc>gqj", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys("o\<Esc>A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai
set ft=c
call cursor(1, 1)
silent call feedkeys("A one two three four five\<Esc>gqq", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai et sw=4
setglobal noai
call cursor(1, 1)
silent call feedkeys("2ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai ts=4
set ai!
call cursor(1, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai
setglobal noai
set noai tw=12 fo+=a
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai et sw=4
call cursor(1, 1)
silent call feedkeys(":change\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai et sw=4
set ai
call cursor(2, 1)
silent call feedkeys(":1append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set ai
setlocal noai
call cursor(1, 1)
silent call feedkeys("ox\<CR>y\<Esc>A\<CR>\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai et sw=4
setlocal noai
set ft=c
call cursor(1, 1)
silent call feedkeys(":change\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("i\<CR>y\<Esc>wwi \<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai!
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>j.o  \<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai tw=10
set noai ts=4
set noai tw=12 fo+=a
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set ai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":1change!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys(":1append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai ts=4
set ai tw=10
call cursor(1, 1)
silent call feedkeys("3onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai ts=4
set noai tw=10
call cursor(1, 1)
silent call feedkeys("gqj", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set ai!
set ft=c
call cursor(1, 1)
silent call feedkeys("cc\<Esc>3onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
setglobal noai
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("gqqA\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai bs=indent,eol,start
set noai ts=4
set noai fo+=ro
call cursor(1, 1)
silent call feedkeys("gqqcc\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai
setlocal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("ox\<Esc>.A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai tw=10
setlocal noai
call cursor(1, 1)
silent call feedkeys("gqq", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai tw=10
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys(":0append\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai tw=10
set noai
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("ox\<C-U>\<Esc>gqj", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai bs=indent,eol,start
setglobal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("2ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai
set noai
set noai tw=12 fo+=a
call cursor(2, 1)
silent call feedkeys("A\<CR>\<Esc>ui\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai!
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<CR>y\<Esc>A \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
setglobal noai
set ft=c
call cursor(1, 1)
silent call feedkeys("2ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai et sw=4
set ai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai!
set noai bs=indent,eol,start
set ft=c
call cursor(3, 1)
silent call feedkeys("3onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai
setglobal noai
set noai cin fo+=ro
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("gqq", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai et sw=4
set ai
call cursor(1, 1)
silent call feedkeys("Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
call cursor(2, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai tw=10
set ai!
call cursor(1, 1)
silent call feedkeys("A \<Esc>ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai bs=indent,eol,start
set ai
call cursor(1, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>A\<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai tw=10
set ai tw=10
set ai fo+=ro
call cursor(3, 1)
silent call feedkeys("Rab\<CR>cd\<Esc>A\<CR>\<C-T>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai tw=10
setlocal noai
call cursor(1, 1)
silent call feedkeys("3onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
setglobal noai
set noai cin fo+=ro
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai et sw=4
set noai
call cursor(1, 1)
silent call feedkeys("i\<CR>y\<Esc>Onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set ai
set noai
set noai fo+=ro
call cursor(1, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai tw=10
set ai
call cursor(1, 1)
silent call feedkeys("Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai bs=indent,eol,start
set noai et sw=4
call cursor(1, 1)
silent call feedkeys(":1change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai et sw=4
set ai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("wwi \<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai ts=4
setlocal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>ox\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai
set ai
call cursor(1, 1)
silent call feedkeys("Rab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set ai!
setlocal noai
set noai tw=12 fo+=a
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":1,2change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai!
setglobal noai
call cursor(1, 1)
silent call feedkeys("gqq", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
setglobal noai
set noai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":append\<CR>\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai
setlocal noai
set noai fo+=ro
call cursor(3, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>i\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
setlocal noai
set ai tw=10
set ai cin
set ft=c
call cursor(2, 1)
silent call feedkeys(":change\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai tw=10
set ai tw=10
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys(":1append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai et sw=4
set ai
set noai fo+=ro
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("2ccx\<Esc>A\<CR>\<C-T>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai
set ai
call cursor(1, 1)
silent call feedkeys("wwi \<CR>x\<Esc>A\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai
call cursor(1, 1)
silent call feedkeys("o\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai bs=indent,eol,start
set noai et sw=4
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("gqjwwi \<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set ai tw=10
set noai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("3onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai
set ai!
set ft=c
call cursor(2, 1)
silent call feedkeys("A\<CR>\<C-T>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
setglobal noai
setglobal noai
set noai fo+=ro
call cursor(1, 1)
silent call feedkeys("o  \<C-U>y\<Esc>ox\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
setlocal noai
set noai tw=10
call cursor(1, 1)
silent call feedkeys("Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai
set ai!
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("A\<CR>\<Esc>cc\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai tw=10
set ai!
call cursor(1, 1)
silent call feedkeys(":1append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai
set noai
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("Onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
setglobal noai
set ai!
set noai cin fo+=ro
set ft=c
call cursor(3, 1)
silent call feedkeys(":$append!\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai
set noai ts=4
call cursor(1, 1)
silent call feedkeys(":append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>Sx\<Esc>O\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>0i\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai
set noai ts=4
call cursor(2, 1)
silent call feedkeys("A\<CR>x\<Esc>Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai
set ai
set noai cin fo+=ro
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("onew\<Esc>O\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set noai tw=10
set noai
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>Sx\<Esc>wi\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai bs=indent,eol,start
set noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ox\<Esc>.0i\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai tw=10
set noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ccx\<Esc>o  \<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai tw=10
set ai!
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ox\<CR>y\<Esc>onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai tw=10
set ai
set noai cin fo+=ro
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(3, 1)
silent call feedkeys("gqj2ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai ts=4
set noai et sw=4
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ox\<C-U>\<Esc>0i\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
setlocal noai
setlocal noai
call cursor(3, 1)
silent call feedkeys("2ccx\<Esc>A\<CR>\<C-D>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai ts=4
setglobal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai tw=10
set ai tw=10
call cursor(2, 1)
silent call feedkeys(":append\<CR>\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys("3onew\<Esc>o\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai
set noai
set ft=c
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai ts=4
set noai
call cursor(1, 1)
silent call feedkeys("Rab\<CR>\<Esc>wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set ai
set noai tw=10
call cursor(2, 1)
silent call feedkeys("Rab\<CR>cd\<Esc>0i\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai tw=10
call cursor(1, 1)
silent call feedkeys(":0append\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai et sw=4
set noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(3, 1)
silent call feedkeys("A\<CR>x\<Esc>Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\t  mixed  indent"])
normal! gg
set ai tw=10
set noai ts=4
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>gR\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai!
set ai!
set ft=c
call cursor(2, 1)
silent call feedkeys("ox\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
setglobal noai
set ai
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("ccx\<Esc>gqq", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai
setglobal noai
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<Esc>Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
setglobal noai
setglobal noai
set ft=c
call cursor(2, 1)
silent call feedkeys(":$append!\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai et sw=4
setlocal noai
set noai tw=12 fo+=a
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ccx\<Esc>A\<CR>\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai bs=indent,eol,start
set noai tw=10
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys(":append\<CR>\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
setlocal noai
set ai
call cursor(1, 1)
silent call feedkeys(":1change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai
setlocal noai
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys("Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai ts=4
set noai
set ai fo+=ro
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai!
setlocal noai
set noai cin fo+=ro
set ft=c
call cursor(2, 1)
silent call feedkeys("i\<CR>y\<Esc>ox\<Esc>.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set ai!
set noai
set ft=c
call cursor(3, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>wi\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai
setglobal noai
call cursor(1, 1)
silent call feedkeys("0i\<CR>\<Esc>ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai et sw=4
set noai tw=10
set ai cin
set ft=c
call cursor(2, 1)
silent call feedkeys(":1insert!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai tw=10
set ai tw=10
call cursor(1, 1)
silent call feedkeys(":1change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
setglobal noai
set noai bs=indent,eol,start
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys(":1change!\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai et sw=4
set noai
set ai fo+=ro
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ox\<Esc>.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai
set noai
set noai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("wwi \<CR>x\<Esc>gqq", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
setglobal noai
set noai
call cursor(1, 1)
silent call feedkeys("o  \<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai tw=10
set noai tw=10
set noai fo+=ro
call cursor(1, 1)
silent call feedkeys(":append\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
setglobal noai
set noai et sw=4
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set ai tw=10
setlocal noai
call cursor(1, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai ts=4
set noai
set noai tw=12 fo+=a
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("i\<CR>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
setglobal noai
set ai tw=10
call cursor(1, 1)
silent call feedkeys("gR\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai et sw=4
setglobal noai
call cursor(1, 1)
silent call feedkeys("wwi \<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai!
set noai bs=indent,eol,start
set ai fo+=ro
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
setglobal noai
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>gqj", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai et sw=4
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys(":change\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai tw=10
set noai ts=4
call cursor(1, 1)
silent call feedkeys("o  \<C-U>y\<Esc>gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai
set ai!
set ft=c
call cursor(1, 1)
silent call feedkeys("gR\<CR>\<Esc>A\<CR>x\<Esc>Sx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
setlocal noai
setglobal noai
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>O\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai
set ai
call cursor(1, 1)
silent call feedkeys("i\<CR>y\<Esc>Onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  /* c", "   * d", "   */"])
normal! gg
set noai tw=10
setglobal noai
call cursor(2, 1)
silent call feedkeys(":change\<CR>p\<CR>q\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai et sw=4
set noai bs=indent,eol,start
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys(":1,2change\<CR>p\<CR>.\<CR>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set ai!
set noai tw=10
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>A \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai ts=4
call cursor(2, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>A\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set ai!
setlocal noai
set noai fo+=ro
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("ccx\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai
set noai ts=4
set noai fo+=ro
set ft=c
call cursor(2, 1)
silent call feedkeys("A\<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai
set ai
call cursor(1, 1)
silent call feedkeys("A one two three four five\<Esc>A\<CR>x\<Esc>j.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
set noai bs=indent,eol,start
setlocal noai
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(2, 1)
silent call feedkeys("onew\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    // comment", "x"])
normal! gg
set noai tw=10
set ai
call cursor(1, 1)
silent call feedkeys("Rab\<CR>cd\<Esc>wi\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
setglobal noai
set noai tw=12 fo+=a
call cursor(2, 1)
silent call feedkeys("A\<CR>x\<Esc>j.", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai tw=10
set ai!
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-T>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai!
set noai
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A\<CR>\<C-D>x\<Esc>A\<CR>\<C-D>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai!
set ai!
call cursor(1, 1)
silent call feedkeys("$i\<CR>\<CR>z\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai tw=10
set noai bs=indent,eol,start
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("wwi \<CR>x\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["\tfoo", "\t\tbar"])
normal! gg
setglobal noai
set noai
call cursor(2, 1)
silent call feedkeys("gqj", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai
set noai ts=4
set noai cin
set ft=c
let &comments = '://,s1:/*,mb:*,ex:*/'
call cursor(1, 1)
silent call feedkeys("A \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai tw=10
call cursor(1, 1)
silent call feedkeys("cc\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["   "])
normal! gg
set noai et sw=4
set noai bs=indent,eol,start
call cursor(1, 1)
silent call feedkeys("cc\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("gR\<CR>\<Esc>Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin
set ft=c
call cursor(2, 1)
silent call feedkeys("gR\<CR>\<Esc>Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("gR\<CR>\<Esc>Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin
set ft=c
call cursor(2, 1)
silent call feedkeys("Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin
set ft=c
call cursor(2, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin
set ft=c
call cursor(2, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin
set ft=c
call cursor(2, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin
set ft=c
call cursor(2, 1)
silent call feedkeys("A\<CR>x\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin
set ft=c
call cursor(2, 1)
silent call feedkeys("ox\<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("gR\<CR>\<Esc>Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai cin
set ft=c
call cursor(2, 1)
silent call feedkeys("gR\<CR>\<Esc>Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("gR\<CR>\<Esc>Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai cin
set ft=c
call cursor(2, 1)
silent call feedkeys("Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai cin
set ft=c
call cursor(2, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai cin
set ft=c
call cursor(2, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai cin
set ft=c
call cursor(2, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai cin
set ft=c
call cursor(2, 1)
silent call feedkeys("A\<CR>x\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai cin
set ft=c
call cursor(2, 1)
silent call feedkeys("ox\<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set ai cin
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("gR\<CR>\<Esc>Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(2, 1)
silent call feedkeys("gR\<CR>\<Esc>Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("gR\<CR>\<Esc>Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(2, 1)
silent call feedkeys("Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("Rab\<CR>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(2, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("gRab\<CR>cd\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(2, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(2, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>q\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(2, 1)
silent call feedkeys("A\<CR>x\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("A\<CR>x\<C-U>\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["", "  x"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(2, 1)
silent call feedkeys("ox\<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  if (x) {", "    y;", "  }"])
normal! gg
set noai cin fo+=ro
set ft=c
call cursor(1, 1)
silent call feedkeys("ox\<C-U>y\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set ai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai tw=10 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai tw=10 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai tw=10 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four five\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set ai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai tw=10 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai tw=10 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai tw=10 fo+=a
call cursor(1, 1)
silent call feedkeys("A one two three four \<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set ai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set ai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set ai tw=12 fo+=a
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["foo"])
normal! gg
set noai tw=10 fo+=a
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["    foo bar"])
normal! gg
set noai tw=10 fo+=a
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
"---
set nonu noru nosc
call setline(1, ["  a b c d e f g h i j k l m n o p"])
normal! gg
set noai tw=10 fo+=a
call cursor(1, 1)
silent call feedkeys("wwwiOne two three four\<Esc>", 'xt')
echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai
echo getpos("'[") getpos("']")
