call feedkeys("abc\<CR>", "t")
let r = input('p> ')
redraw
echo r
"---
call feedkeys("abc\<Esc>", "t")
let r = [input('p> ')]
redraw
echo r
"---
call feedkeys("abc\<Esc>", "t")
let r = [input({'prompt': 'p> ', 'cancelreturn': 'CANCEL'})]
redraw
echo r
"---
call feedkeys("abc\<CR>", "t")
let r = [input({'prompt': 'p> ', 'cancelreturn': 'CANCEL', 'default': 'dd'})]
redraw
echo r
"---
call feedkeys("X\<CR>", "t")
let r = [input('p> ', 'def')]
redraw
echo r
"---
call feedkeys("ab\<Left>X\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
call feedkeys("ab\<C-C>", "t")
let r = [input('p> ', 'x')]
redraw
echo r
"---
call feedkeys("secret\<CR>", "t")
let r = [inputsecret('p> ', 'q')]
redraw
echo r
"---
call feedkeys("one\<CR>", "t")
let r = [inputdialog('p> ', 'q')]
redraw
echo r
"---
call feedkeys("a\<CR>", "t")
let r = [input("l1\nl2> ")]
redraw
echo r
"---
call feedkeys("a\<CR>", "t")
let r = [input('p> '), histget('@', -1), histnr('@')]
redraw
echo r
"---
call feedkeys("a\<CR>b\<CR>", "t")
let r = [input('p> '), input('q> '), histget('@', -2), histget('@', -1)]
redraw
echo r
"---
call feedkeys("a\<CR>", "t")
let r = [inputsecret('p> '), histnr('@')]
redraw
echo r
"---
let g:l = []
autocmd CmdlineEnter * call add(g:l, ['enter', expand('<afile>'), getcmdtype(), getcmdline(), getcmdprompt(), v:event])
autocmd CmdlineChanged * call add(g:l, ['chg', getcmdtype(), getcmdline(), getcmdpos(), getcmdscreenpos()])
autocmd CmdlineLeave * call add(g:l, ['leave', getcmdtype(), getcmdline(), v:event, v:char])
call feedkeys("ab\<CR>", "t")
let r = [input('p> ', 'x')]
redraw
echo r g:l
"---
let g:l = []
autocmd CmdlineLeave * call add(g:l, ['leave', getcmdtype(), v:event])
call feedkeys("ab\<Esc>", "t")
let r = [input('p> ')]
redraw
echo r g:l
"---
echo [inputsave(), inputsave(), inputrestore(), inputrestore(), inputrestore()]
"---
call feedkeys("\<Esc>", "t")
let r = input()
redraw
echo r
"---
call feedkeys("\<Esc>", "t")
let r = input(1)
redraw
echo r
"---
call feedkeys("\<Esc>", "t")
let r = input('a', 1)
redraw
echo r
"---
call feedkeys("\<Esc>", "t")
let r = input({})
redraw
echo r
"---
call feedkeys("\<Esc>", "t")
let r = input({'prompt': 1})
redraw
echo r
"---
call feedkeys("\<Esc>", "t")
let r = input({'prompt': 'a', 'foo': 1})
redraw
echo r
"---
call feedkeys("\<Esc>", "t")
let r = input({'prompt': 'a', 'cancelreturn': 5})
redraw
echo r
"---
call feedkeys("\<Esc>", "t")
let r = input('a', 'b', 'nosuch')
redraw
echo r
"---
call feedkeys("\<Esc>", "t")
let r = input('a', 'b', 'file', 1)
redraw
echo r
"---
call feedkeys("\<Esc>", "t")
let r = inputsecret()
redraw
echo r
"---
call feedkeys("\<Esc>", "t")
let r = inputsecret('a', 1)
redraw
echo r
"---
call feedkeys("\<Esc>", "t")
let r = inputdialog()
redraw
echo r
"---
call feedkeys("\<Esc>", "t")
let r = inputdialog('a', 'b', 'c')
redraw
echo r
"---
call feedkeys("\<Esc>", "t")
let r = [inputdialog('a', 'b', 'CANCEL')]
redraw
echo r
"---
call feedkeys("abc\<CR>", "t")
let r = [input("p> ", "", "file")]
redraw
echo r
"---
call feedkeys("a\<C-U>b\<CR>", "t")
let r = [input('p> ', 'zz')]
redraw
echo r
"---
call histadd('@', 'old')
call feedkeys("\<Up>\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
normal! :let g:x = input('p> ')
echo g:x
"---
normal! :let g:x = input('p> ')ab
echo g:x
"---
call setline(1, 'abc')
call feedkeys("zz\<CR>", "t")
let r = [input('p> '), getline(1), mode()]
redraw
echo r
"---
call feedkeys("1\<CR>", "t")
let r = inputlist(["Select:", "1. a", "2. b"])
redraw
echo r
"---
call feedkeys("2\<CR>", "t")
let r = inputlist(["Select:", "1. a", "2. b"])
redraw
echo r
"---
call feedkeys("\<CR>", "t")
let r = inputlist(["Select:", "1. a", "2. b"])
redraw
echo r
"---
call feedkeys("q\<CR>", "t")
let r = inputlist(["a"])
redraw
echo r
"---
call feedkeys("9\<CR>", "t")
let r = inputlist(["a"])
redraw
echo r
"---
call feedkeys("-3\<CR>", "t")
let r = inputlist(["a"])
redraw
echo r
"---
call feedkeys("\<Esc>", "t")
let r = inputlist(["a"])
redraw
echo r
"---
call feedkeys("1\<CR>", "t")
let r = inputlist([])
redraw
echo r
"---
call feedkeys("1\<CR>", "t")
let r = inputlist("x")
redraw
echo r
"---
call feedkeys("1\<CR>", "t")
let r = inputlist([1, "b"])
redraw
echo r
"---
call feedkeys("1a\<CR>", "t")
let r = inputlist(["a"])
redraw
echo r
"---
call feedkeys("12\<BS>3\<CR>", "t")
let r = inputlist(["a"])
redraw
echo r
"---
call feedkeys("\<CR>", "t")
let r = confirm()
redraw
echo r
"---
call feedkeys("\<CR>", "t")
let r = confirm({})
redraw
echo r
"---
call feedkeys("\<CR>", "t")
let r = confirm("hi", {})
redraw
echo r
"---
cnoremap a b
call feedkeys("a\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cnoremap <expr> a 'x'
call feedkeys("a\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cnoremap ab X
call feedkeys("ab\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cnoremap ab X
call feedkeys("a\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cnoremap ab X
call feedkeys("abab\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cnoremap <C-A> hello
call feedkeys("\<C-A>\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cnoremap q <CR>
call feedkeys("abq", "t")
let r = [input('p> ')]
redraw
echo r
"---
cnoremap x y
cnoremap y z
call feedkeys("x\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cnoremap x y
cnoremap y z
call feedkeys("x\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cnoremap <expr> a getcmdline()
call feedkeys("xa\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cnoremap <expr> a getcmdtype()
call feedkeys("a\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cabbrev xx yy
call feedkeys("xx \<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cabbrev xx yy
call feedkeys("xx\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cnoremap <Esc> <CR>
call feedkeys("ab\<Esc>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cnoremap a <Nop>
call feedkeys("a\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cnoremap a <C-U>z
call feedkeys("xxa\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
inoremap a b
call feedkeys("a\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cnoremap a b
cnoremap <buffer> b c
call feedkeys("a\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cnoremap a bb
call feedkeys("a\<CR>", "t")
let r = [input('p> ', 'z')]
redraw
echo r
"---
nnoremap a b
call feedkeys("a\<CR>", "t")
let r = [input('p> ')]
redraw
echo r
"---
cnoremap <silent> a b
call feedkeys("a\<CR>", "t")
let r = [inputsecret('p> ')]
redraw
echo r
"---
cnoremap a b
call feedkeys("a\<CR>", "t")
let r = [inputdialog('p> ')]
redraw
echo r
