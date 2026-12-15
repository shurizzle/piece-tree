set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2> \<F2>\<C-W>\<F2>\<Left>\<F2>y\<F2>\<C-T>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-D>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<Left>\<F2>y\<F2>\<Left>\<F2>\<Left>\<F2>\<C-U>\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2> \<F2>\<Left>\<F2>\<BS>\<F2>\<C-D>\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-D>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$grq", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set ts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-N>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=indent,eol
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-V>\<Tab>\<F2>\<BS>\<F2>\<Right>\<F2>Z\<F2> \<F2>\<C-T>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set noshowmode
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-N>\<F2>\<C-W>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-N>\<F2>\<C-O>l\<F2>Z\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set ts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-W>\<F2>x\<F2>\<C-V>\<Tab>\<F2>\<C-W>\<F2>日\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<CR>\<F2>\<C-U>\<F2>\<C-U>\<F2>a\<F2>b\<F2>\<C-R>a\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set sw=2 sts=-1
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>a\<F2>b\<F2>\<C-D>\<F2>\<BS>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set bs=
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<BS>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set sw=2 sts=-1
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>é\<F2>\<C-N>\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set list
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2> \<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>é\<F2>\<Insert>\<F2>\<BS>\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-R>a\<F2>\<BS>\<F2>Z\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=indent,eol
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<C-T>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<BS>\<F2>\<Insert>\<F2>a\<F2>b\<F2>Z\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-D>\<F2>\<End>\<F2>\<C-T>\<F2>\<BS>\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<Tab>\<F2>\<C-T>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<Tab>\<F2>\<C-N>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set et sw=4 sts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set et sw=4 sts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Home>\<F2>\<C-N>\<F2>\<End>\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set et sw=4 sts=4
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("wgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set ts=4
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-H>\<F2>\<Right>\<F2>\<C-R>a\<F2>\<C-O>l\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set noshowmode
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-H>\<F2>é\<F2>y\<F2>\<Del>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set sw=2 sts=-1
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-D>\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set noshowmode
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-V>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set noshowmode
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<C-V>\<Tab>\<F2>\<C-T>\<F2>\<C-D>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set sw=2 sts=-1
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>1\<F2>2\<F2>3\<F2>\<Tab>\<F2>\<C-H>\<F2>\<C-V>\<Tab>\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set ts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-V>065\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Insert>\<F2>\<C-O>l\<F2>\<C-W>\<F2>é\<F2>\<BS>\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-O>l\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set sw=2 sts=-1
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-W>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-N>\<F2>x\<F2>\<C-U>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>a\<F2>b\<F2>\<C-O>l\<F2>\<C-H>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set sw=2 sts=-1
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>Z\<F2>\<BS>\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set sw=2 sts=-1
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>é\<F2>y\<F2>\<C-T>\<F2>\<C-N>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("5r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=indent,eol
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<BS>\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<C-V>065", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-H>\<F2>\<Insert>\<F2>\<C-V>065\<F2>\<C-O>l\<F2>\<C-R>a\<F2>\<C-D>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-H>\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("wgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=indent,eol
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<BS>\<F2>\<CR>\<F2>y\<F2>1\<F2>2\<F2>3\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<BS>\<F2>\<C-T>\<F2>\<Insert>\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-U>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set list
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>é\<F2>\<BS>\<F2>\<Del>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set list
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-T>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>y\<F2>\<Insert>\<F2>x\<F2>\<Insert>\<F2>\<C-D>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-T>\<F2>1\<F2>2\<F2>3\<F2>\<C-D>\<F2>Z\<F2>\<C-O>l\<F2>\<C-T>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=indent,eol
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<Del>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set ts=4
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-O>l\<F2>\<BS>\<F2>\<End>\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-N>\<F2>\<BS>\<F2>\<Right>\<F2>\<Left>\<F2>é\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=indent,eol
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Tab>\<F2>\<C-O>l\<F2>\<C-R>a\<F2>\<BS>\<F2>\<C-N>\<F2>\<C-T>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set ts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<BS>\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set ts=4
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<C-V>065", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set bs=
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set bs=indent,eol
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-H>\<F2>\<Insert>\<F2>\<C-T>\<F2>\<BS>\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>x\<F2>日\<F2>x\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2> \<F2>\<C-H>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set list
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=indent,eol
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>a\<F2>b\<F2>\<Left>\<F2>Z\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<BS>\<F2>\<Insert>\<F2>é\<F2>\<CR>\<F2>\<BS>\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set list
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>1\<F2>2\<F2>3\<F2>\<C-D>\<F2>\<C-D>\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set ts=4
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>a\<F2>b\<F2>\<BS>\<F2>\<C-R>a\<F2>y\<F2>\<C-D>\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set et sw=4 sts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<Del>\<F2>\<Insert>\<F2>\<BS>\<F2>\<C-U>\<F2>\<Insert>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set list
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set ts=4
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<End>\<F2>\<C-V>\<Tab>\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set et sw=4 sts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>1\<F2>2\<F2>3\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set sw=2 sts=-1
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-O>l\<F2>\<C-T>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-V>065\<F2>\<BS>\<F2>a\<F2>b\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-R>a\<F2>x\<F2>Z\<F2>\<C-U>\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<Insert>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<C-V>065", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-D>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set et sw=4 sts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-T>\<F2>\<CR>\<F2>\<C-D>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-R>a\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set et sw=4 sts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2> \<F2>\<Right>\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set list
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>é\<F2>\<C-U>\<F2>y\<F2>\<Tab>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("4lgr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>日\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set list
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>日\<F2> \<F2>x\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set list
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<End>\<F2>\<Tab>\<F2>\<C-U>\<F2>\<C-W>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set ts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set bs=
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set et sw=4 sts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>Z\<F2>x\<F2>\<C-H>\<F2>\<CR>\<F2> \<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set bs=indent,eol
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-R>a\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-V>\<Tab>\<F2>\<C-W>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set list
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>Z\<F2>\<Insert>\<F2>y\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>Z\<F2>\<Tab>\<F2> \<F2>\<C-V>065\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<CR>\<F2>\<Del>\<F2>\<C-D>\<F2>a\<F2>b\<F2>\<End>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=indent,eol
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<BS>\<F2>\<Del>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set et sw=4 sts=4
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set bs=
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-V>\<Tab>\<F2>y\<F2> \<F2>x\<F2>\<C-R>a\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>a\<F2>b\<F2>日\<F2>\<C-V>\<Tab>\<F2>\<Right>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<BS>\<F2>é\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>y\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-D>\<F2>é\<F2>\<Insert>\<F2>\<C-D>\<F2>Z\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set list
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-V>065\<F2>y\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<Tab>\<F2>\<C-U>\<F2>\<Del>\<F2>\<C-U>\<F2>\<Tab>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>1\<F2>2\<F2>3\<F2>\<C-W>\<F2>\<C-V>\<Tab>\<F2>\<End>\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("wgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set et sw=4 sts=4
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-W>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>y\<F2>\<Right>\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-U>\<F2>\<Right>\<F2>a\<F2>b\<F2>\<Tab>\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<C-V>065", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("4lgr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set bs=indent,eol
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-O>l\<F2>\<C-W>\<F2>\<C-V>\<Tab>\<F2>\<C-T>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<CR>\<F2>\<C-V>\<Tab>\<F2>\<End>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set list
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-O>l\<F2>y\<F2>y\<F2>\<Insert>\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set sw=2 sts=-1
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<C-V>065", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-N>\<F2>\<C-H>\<F2> \<F2>\<Tab>\<F2>é\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set noshowmode
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<BS>\<F2>\<C-T>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=indent,eol
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-W>\<F2>y\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<Home>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-D>\<F2>\<C-T>\<F2>\<Left>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set list
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-U>\<F2>\<C-W>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Del>\<F2>y\<F2>\<BS>\<F2>\<C-H>\<F2>\<C-T>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set et sw=4 sts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set list
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Left>\<F2>\<BS>\<F2>\<Left>\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set ts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set ts=4
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>y\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set sw=2 sts=-1
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-V>065\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>y\<F2>1\<F2>2\<F2>3\<F2>\<Del>\<F2>\<Home>\<F2>\<C-R>a\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set ts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("4lgr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-V>065\<F2>\<C-O>l\<F2>\<Home>\<F2>\<C-T>\<F2>\<BS>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<CR>\<F2>\<C-U>\<F2>a\<F2>b\<F2>\<Insert>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<CR>\<F2>\<Left>\<F2>1\<F2>2\<F2>3\<F2>\<BS>\<F2>\<Home>\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>y\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>x\<F2>x\<F2>y\<F2>é\<F2>\<C-N>\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set list
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<BS>\<F2>y\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set sw=2 sts=-1
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<Del>\<F2>x\<F2>\<Home>\<F2>\<C-V>065\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Left>\<F2>\<Tab>\<F2>\<C-N>\<F2>a\<F2>b\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<BS>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set ts=4
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set sw=2 sts=-1
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-H>\<F2>\<Tab>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Home>\<F2>\<C-N>\<F2>\<C-D>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set et sw=4 sts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("wgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-V>\<Tab>\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set et sw=4 sts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-D>\<F2>\<Del>\<F2>\<BS>\<F2>日\<F2>\<C-V>\<Tab>\<F2>\<C-V>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<CR>\<F2>\<C-T>\<F2>\<Tab>\<F2>\<BS>\<F2>\<BS>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-W>\<F2>日\<F2>\<CR>\<F2>\<BS>\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-U>\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=indent,eol
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set list
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>a\<F2>b\<F2>\<Home>\<F2>\<C-V>065\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set ts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set list
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<Insert>\<F2>\<C-V>065\<F2>a\<F2>b\<F2>\<CR>\<F2>\<C-O>l\<F2>\<Del>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<Insert>\<F2>\<C-N>\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-V>\<Tab>\<F2>x\<F2>\<Right>\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2> \<F2>y\<F2>\<BS>\<F2>\<C-D>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set sw=2 sts=-1
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-D>\<F2>\<Tab>\<F2>\<C-N>\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set sw=2 sts=-1
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<Tab>\<F2>\<C-O>l\<F2>日\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set et sw=4 sts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-U>\<F2>\<C-U>\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set list
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<Left>\<F2>\<BS>\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set sw=2 sts=-1
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<Tab>\<F2>日\<F2>é\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set ts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<C-H>\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set ts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>é\<F2>\<End>\<F2>\<C-H>\<F2>\<C-R>a\<F2>\<C-W>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set bs=indent,eol
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-R>a\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=indent,eol
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<Right>\<F2>\<Insert>\<F2>Z\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set list
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set noshowmode
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=indent,eol
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>a\<F2>b\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set et sw=4 sts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Home>\<F2>\<C-D>\<F2>日\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set bs=indent,eol
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<CR>\<F2>\<C-H>\<F2>é\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-R>a\<F2>\<CR>\<F2>\<C-R>a\<F2>日\<F2>\<C-D>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set ts=4
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<BS>\<F2>\<C-H>\<F2>\<C-V>\<Tab>\<F2>\<C-W>\<F2>\<C-V>065\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set sw=2 sts=-1
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-V>065\<F2>\<BS>\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<BS>\<F2>\<C-T>\<F2>\<BS>\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<BS>\<F2>é\<F2>\<Left>\<F2>\<Insert>\<F2>Z\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set list
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<BS>\<F2> \<F2>x\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-U>\<F2>\<Right>\<F2>é\<F2>\<Insert>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set sw=2 sts=-1
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-V>065\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set noshowmode
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Left>\<F2>\<C-T>\<F2>y\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set noshowmode
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>Z\<F2>x\<F2>\<C-O>l\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set sw=2 sts=-1
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<Left>\<F2>\<CR>\<F2>\<C-V>\<Tab>\<F2>\<Del>\<F2>\<Del>\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-R>a\<F2>\<C-V>\<Tab>\<F2>\<C-O>l\<F2>1\<F2>2\<F2>3\<F2>\<BS>\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>Z\<F2>\<C-U>\<F2>\<BS>\<F2>\<BS>\<F2>\<Del>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-V>\<Tab>\<F2>\<C-R>a\<F2>\<C-O>l\<F2>日\<F2>é\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<Home>\<F2>\<End>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<Home>\<F2>\<C-H>\<F2>\<Right>\<F2>\<BS>\<F2>a\<F2>b\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=indent,eol
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-U>\<F2>\<C-O>l\<F2>\<C-U>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=indent,eol
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<BS>\<F2>\<C-V>065\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<Home>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<Tab>\<F2>\<BS>\<F2>\<Left>\<F2>\<End>\<F2>x\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set bs=indent,eol
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-R>a\<F2>\<C-T>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("5r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set et sw=4 sts=4
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<CR>\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<BS>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set sw=2 sts=-1
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2> \<F2>\<C-V>\<Tab>\<F2>\<End>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>Z\<F2>\<BS>\<F2>\<BS>\<F2>\<Left>\<F2>\<CR>\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set list
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Home>\<F2>\<C-T>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-O>l\<F2>\<Del>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set ts=4
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<BS>\<F2>\<C-W>\<F2>\<BS>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set list
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set et sw=4 sts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2> \<F2>\<C-U>\<F2>\<C-H>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set et sw=4 sts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-V>\<Tab>\<F2>\<C-D>\<F2>1\<F2>2\<F2>3\<F2>é\<F2>\<C-V>\<Tab>\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set list
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set et sw=4 sts=4
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2> \<F2>\<BS>\<F2>\<C-V>\<Tab>\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<BS>\<F2>\<CR>\<F2>\<CR>\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("5r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>é\<F2>\<C-V>\<Tab>\<F2>x\<F2>\<Home>\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set list
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$grq", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Del>\<F2>\<C-R>a\<F2>\<End>\<F2>\<BS>\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-H>\<F2>\<Insert>\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>a\<F2>b\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>Z\<F2> \<F2>\<C-W>\<F2>\<C-N>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set noshowmode
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>a\<F2>b\<F2> \<F2>\<Del>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>x\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("5r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set noshowmode
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-V>\<Tab>\<F2> \<F2>\<C-W>\<F2>a\<F2>b\<F2> \<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<End>\<F2>\<BS>\<F2> \<F2> \<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set noshowmode
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set ts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set noshowmode
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set et sw=4 sts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-V>065\<F2>\<C-H>\<F2>\<Left>\<F2>\<Home>\<F2>\<BS>\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<CR>\<F2>a\<F2>b\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$grq", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=indent,eol
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2> \<F2>\<BS>\<F2> \<F2>\<C-T>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>Z\<F2>\<C-V>\<Tab>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("5r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=indent,eol
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set noshowmode
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("wgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set ts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-R>a\<F2>\<C-R>a\<F2>\<C-H>\<F2>\<BS>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-U>\<F2>x\<F2>\<C-W>\<F2>日\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set et sw=4 sts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<BS>\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-O>l\<F2>y\<F2>\<C-T>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>a\<F2>b\<F2>\<BS>\<F2>\<C-H>\<F2>\<C-H>\<F2>\<C-T>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=indent,eol
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<C-N>\<F2>é\<F2>\<C-V>065\<F2>a\<F2>b\<F2> \<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set noshowmode
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("wgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set noshowmode
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-N>\<F2>\<C-V>\<Tab>\<F2>\<BS>\<F2>\<Del>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set list
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<Insert>\<F2>\<BS>\<F2>x\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=indent,eol
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("5r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set list
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<BS>\<F2>\<C-H>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set list
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=indent,eol
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<Right>\<F2>\<C-V>065\<F2>\<C-T>\<F2>\<C-H>\<F2>\<C-T>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set et sw=4 sts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$grq", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set sw=2 sts=-1
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-V>065\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set noshowmode
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-H>\<F2>Z\<F2>日\<F2>\<C-W>\<F2>\<BS>\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("5r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-T>\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-N>\<F2>\<C-D>\<F2>x\<F2>\<BS>\<F2>\<C-U>\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set sw=2 sts=-1
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-V>065\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set ts=4
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<Home>\<F2>\<Home>\<F2>y\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set et sw=4 sts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>Z\<F2>\<C-W>\<F2>\<Tab>\<F2>\<C-V>\<Tab>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-V>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>1\<F2>2\<F2>3\<F2>\<C-R>a\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set noshowmode
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("5r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("5r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-U>\<F2>\<Insert>\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set sw=2 sts=-1
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>x\<F2>\<BS>\<F2>\<Home>\<F2>é\<F2>\<CR>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=indent,eol
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-V>\<Tab>\<F2>\<C-V>\<Tab>\<F2>\<C-H>\<F2>\<Home>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set et sw=4 sts=4
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("wgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<Tab>\<F2>\<CR>\<F2>a\<F2>b\<F2>\<C-V>\<Tab>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set noshowmode
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-D>\<F2>\<CR>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>Z\<F2>\<C-N>\<F2>日\<F2>\<End>\<F2>a\<F2>b\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<End>\<F2>\<BS>\<F2>\<Tab>\<F2>Z\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=indent,eol
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("wgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set ts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<BS>\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set list
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("4lgr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-V>065\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>日\<F2>\<Left>\<F2>\<C-H>\<F2>\<CR>\<F2>\<Left>\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set et sw=4 sts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<BS>\<F2>1\<F2>2\<F2>3\<F2>y\<F2>1\<F2>2\<F2>3\<F2>a\<F2>b\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Del>\<F2>Z\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-V>065\<F2>\<C-V>\<Tab>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-R>a\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set bs=indent,eol
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-W>\<F2>\<C-V>065\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<Insert>\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-H>\<F2> \<F2>\<C-D>\<F2>\<C-V>065\<F2>\<End>\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set list
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<BS>\<F2>x\<F2>\<C-W>\<F2>\<C-R>a\<F2>\<Tab>\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("5r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<BS>\<F2>日\<F2>\<C-D>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<Del>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=indent,eol
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set sw=2 sts=-1
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=indent,eol
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Del>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-T>\<F2>a\<F2>b\<F2>1\<F2>2\<F2>3\<F2>\<C-O>l\<F2>日\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set et sw=4 sts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<BS>\<F2>\<CR>\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=indent,eol
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-R>a\<F2>\<Del>\<F2>日\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("wgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set ts=4
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set sw=2 sts=-1
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set et sw=4 sts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-O>l\<F2>\<C-W>\<F2>\<Left>\<F2>\<Tab>\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set sw=2 sts=-1
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>a\<F2>b\<F2>é\<F2>\<C-U>\<F2>\<Right>\<F2>\<Right>\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set noshowmode
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-V>065\<F2>\<C-W>\<F2>\<C-R>a\<F2>\<C-O>l\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set sw=2 sts=-1
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<CR>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<Left>\<F2>\<C-V>065\<F2>\<C-W>\<F2>\<C-T>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set ts=4
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<C-V>065", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-D>\<F2>日\<F2>\<Tab>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>a\<F2>b\<F2>\<Tab>\<F2>\<Left>\<F2> \<F2>\<Del>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set et sw=4 sts=4
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>x\<F2>\<C-H>\<F2>\<BS>\<F2> \<F2>\<CR>\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set ts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("4lgr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set bs=indent,eol
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-H>\<F2>é\<F2>\<Left>\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set ts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set ts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>Z\<F2>\<C-W>\<F2>\<BS>\<F2>\<C-T>\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set noshowmode
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set et sw=4 sts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<BS>\<F2>x\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<BS>\<F2>\<C-W>\<F2>\<Left>\<F2>\<Left>\<F2>\<C-T>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<End>\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>Z\<F2>\<BS>\<F2>\<End>\<F2>\<BS>\<F2>\<Del>\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set list
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<C-O>l\<F2>\<BS>\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>é\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set list
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>日\<F2>\<Left>\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=indent,eol
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<BS>\<F2>Z\<F2>\<Tab>\<F2>\<Left>\<F2>Z\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set et sw=4 sts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-V>065\<F2>\<Del>\<F2>a\<F2>b\<F2>Z\<F2>\<C-H>\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=indent,eol
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<BS>\<F2>\<CR>\<F2>\<C-N>\<F2>x\<F2>\<Tab>\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set noshowmode
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2> \<F2>\<Tab>\<F2>\<CR>\<F2>\<Del>\<F2>y\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<BS>\<F2>a\<F2>b\<F2>\<Del>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set list
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>y\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<Right>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-V>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set noshowmode
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set list
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>a\<F2>b\<F2>\<C-D>\<F2>é\<F2>\<C-O>l\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=indent,eol
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set ts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-T>\<F2>\<BS>\<F2>é\<F2>\<BS>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<End>\<F2>Z\<F2>x\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<BS>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>x\<F2>\<C-W>\<F2>\<End>\<F2>\<C-N>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set et sw=4 sts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<Tab>\<F2>\<BS>\<F2>\<Home>\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>a\<F2>b\<F2>\<C-W>\<F2>y\<F2>\<CR>\<F2>\<Left>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-V>065\<F2>\<CR>\<F2>\<CR>\<F2>\<C-W>\<F2>\<Tab>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=indent,eol
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<Left>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-V>\<Tab>\<F2>\<Tab>\<F2>\<Left>\<F2>y\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-V>065\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-V>\<Tab>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set et sw=4 sts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-U>\<F2>1\<F2>2\<F2>3\<F2>\<BS>\<F2>1\<F2>2\<F2>3\<F2>y\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>x\<F2>日\<F2>\<CR>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set sw=2 sts=-1
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-H>\<F2>\<C-R>a\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-W>\<F2>\<BS>\<F2>x\<F2>\<BS>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set sw=2 sts=-1
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-V>065\<F2>a\<F2>b\<F2>\<Del>\<F2>\<C-N>\<F2>\<BS>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set list
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<End>\<F2>\<C-U>\<F2>1\<F2>2\<F2>3\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<Right>\<F2>\<Del>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-H>\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-N>\<F2>\<C-D>\<F2>\<BS>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set ts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Del>\<F2>\<Insert>\<F2>a\<F2>b\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set list
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("wgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-O>l\<F2>\<C-O>l\<F2>\<C-H>\<F2>\<BS>\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=indent,eol
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-W>\<F2>\<C-T>\<F2>\<Left>\<F2>\<C-R>a\<F2>\<Left>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set et sw=4 sts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-H>\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<Insert>\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set et sw=4 sts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set list
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2> \<F2>\<C-V>\<Tab>\<F2>\<Insert>\<F2>\<C-R>a\<F2>\<Del>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set bs=
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<Home>\<F2>\<C-U>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>日\<F2>\<BS>\<F2>\<C-N>\<F2>\<C-D>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=indent,eol
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Insert>\<F2>\<C-R>a\<F2>a\<F2>b\<F2>Z\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set noshowmode
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-V>\<Tab>\<F2>\<C-U>\<F2>\<C-W>\<F2>y\<F2>\<C-N>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set noshowmode
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-U>\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set noshowmode
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<BS>\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set list
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>1\<F2>2\<F2>3\<F2>\<Insert>\<F2>\<End>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-H>\<F2>\<C-V>065\<F2>\<C-V>065\<F2>\<C-R>a\<F2>日\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set ts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set list
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-D>\<F2>\<BS>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-V>\<Tab>\<F2>y\<F2>\<C-H>\<F2>\<C-O>l\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>é\<F2>\<C-V>065\<F2>\<C-H>\<F2>y\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-D>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set list
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-U>\<F2>\<C-T>\<F2>1\<F2>2\<F2>3\<F2>\<C-V>065\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<BS>\<F2>\<BS>\<F2>\<Tab>\<F2>é\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set ts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>é\<F2>\<C-W>\<F2>\<Home>\<F2>\<BS>\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>Z\<F2>\<C-V>065\<F2>\<Left>\<F2>\<C-H>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set ts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<Home>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-V>065\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>x\<F2>\<Del>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=indent,eol
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>é\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=indent,eol
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-V>065\<F2>é\<F2>a\<F2>b\<F2>y\<F2>\<C-N>\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=indent,eol
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-N>\<F2>\<C-D>\<F2>\<Del>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set et sw=4 sts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Home>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<CR>\<F2>\<Insert>\<F2>\<C-D>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-O>l\<F2>\<C-U>\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>Z\<F2>\<BS>\<F2>\<C-R>a\<F2>\<C-W>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set ts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<Left>\<F2>\<C-D>\<F2>\<End>\<F2>Z\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>y\<F2>日\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2> \<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2> \<F2>\<Home>\<F2>日\<F2>\<Right>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Insert>\<F2>\<C-N>\<F2>é\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=indent,eol
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2> \<F2>\<BS>\<F2>\<C-V>\<Tab>\<F2>\<CR>\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set et sw=4 sts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-D>\<F2>\<Tab>\<F2>é\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<Left>\<F2>\<Tab>\<F2>\<C-N>\<F2>\<Del>\<F2>\<CR>\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2> \<F2>\<BS>\<F2>\<Left>\<F2>1\<F2>2\<F2>3\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<C-V>065", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>日\<F2>x\<F2>\<BS>\<F2>\<C-V>065\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<C-V>065", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>日\<F2>\<Home>\<F2>\<C-R>a\<F2>\<C-O>l\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=indent,eol
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<C-H>\<F2>\<Home>\<F2>\<Home>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set sw=2 sts=-1
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<Insert>\<F2>\<Insert>\<F2> \<F2>Z\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("4lgr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-O>l\<F2>\<End>\<F2>\<BS>\<F2>\<C-H>\<F2>\<C-U>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set noshowmode
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>x\<F2>\<BS>\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set list
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>é\<F2>\<BS>\<F2>\<C-D>\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set ts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>Z\<F2>\<BS>\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set bs=
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set bs=indent,eol
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>日\<F2>\<CR>\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set et sw=4 sts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<Tab>\<F2>a\<F2>b\<F2>\<C-H>\<F2>日\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<Home>\<F2>\<C-O>l\<F2>\<BS>\<F2>\<Del>\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set list
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-W>\<F2>\<BS>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set ts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<Del>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set ts=4
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set noshowmode
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<Del>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=indent,eol
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-D>\<F2>\<C-V>065\<F2>\<Insert>\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=indent,eol
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-H>\<F2>y\<F2>\<Home>\<F2>\<C-D>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set sw=2 sts=-1
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<BS>\<F2>\<Del>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-N>\<F2>日\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set noshowmode
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2> \<F2>\<C-O>l\<F2>\<BS>\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set ts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-V>\<Tab>\<F2>\<C-T>\<F2>\<C-H>\<F2>\<C-V>065\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<C-T>\<F2>\<Home>\<F2>\<BS>\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("5r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=indent,eol
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2> \<F2>\<End>\<F2>\<Right>\<F2>\<C-O>l\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set list
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<C-U>\<F2>\<C-U>\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-O>l\<F2>1\<F2>2\<F2>3\<F2>\<BS>\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set list
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<Del>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>Z\<F2>\<End>\<F2>\<Right>\<F2>\<Right>\<F2>\<C-H>\<F2>\<C-T>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<Left>\<F2>1\<F2>2\<F2>3\<F2>\<Home>\<F2>Z\<F2>\<C-W>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<Right>\<F2>\<Home>\<F2>y\<F2>y\<F2>\<C-D>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-T>\<F2>\<Left>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=indent,eol
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-N>\<F2>x\<F2>\<CR>\<F2>\<End>\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set bs=indent,eol
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<BS>\<F2>\<Del>\<F2>Z\<F2>\<Left>\<F2> \<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set list
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=indent,eol
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set noshowmode
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<Tab>\<F2> \<F2>\<C-U>\<F2>日\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Del>\<F2>\<Tab>\<F2>\<End>\<F2>\<BS>\<F2>\<Tab>\<F2>\<C-D>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Tab>\<F2>\<C-V>065\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<BS>\<F2> \<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set list
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<End>\<F2> \<F2>\<BS>\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set ts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-R>a\<F2>1\<F2>2\<F2>3\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-W>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set sw=2 sts=-1
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<C-U>\<F2>日\<F2>\<Home>\<F2>1\<F2>2\<F2>3\<F2>\<C-H>\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("wgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-D>\<F2>Z\<F2>a\<F2>b\<F2>\<BS>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-V>\<Tab>\<F2>\<Left>\<F2>\<Left>\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>日\<F2>\<C-U>\<F2>\<Insert>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set ts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Right>\<F2>\<C-U>\<F2>Z\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<Insert>\<F2>\<Del>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>y\<F2>\<C-U>\<F2>\<CR>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set list
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>x\<F2>\<C-R>a\<F2>\<End>\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<C-V>065", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set list
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<Home>\<F2>\<Home>\<F2>\<C-D>\<F2>Z\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set noshowmode
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>x\<F2>\<C-D>\<F2>\<Del>\<F2>\<Tab>\<F2>x\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>Z\<F2>\<C-D>\<F2>\<C-T>\<F2>\<C-W>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<End>\<F2>\<Tab>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-T>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set noshowmode
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>x\<F2>\<BS>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-R>a\<F2>\<End>\<F2>\<Right>\<F2>\<C-H>\<F2>\<End>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<CR>\<F2>\<C-D>\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>日\<F2> \<F2>y\<F2>\<C-H>\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set et sw=4 sts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set sw=2 sts=-1
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>日\<F2>\<C-N>\<F2>\<Del>\<F2>\<BS>\<F2>\<End>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-U>\<F2>\<C-V>065\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set et sw=4 sts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>x\<F2>a\<F2>b\<F2>\<Tab>\<F2>Z\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=indent,eol
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Left>\<F2>\<CR>\<F2>y\<F2>Z\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>é\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Home>\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set et sw=4 sts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<BS>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-V>065\<F2>\<C-V>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<CR>\<F2>\<BS>\<F2>\<C-D>\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set ts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>a\<F2>b\<F2>a\<F2>b\<F2>\<C-U>\<F2> \<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<Tab>\<F2> \<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set ts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set ts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-O>l\<F2>\<Right>\<F2>é\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set et sw=4 sts=4
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>1\<F2>2\<F2>3\<F2>\<Insert>\<F2>日\<F2>\<C-N>\<F2>\<CR>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<Tab>\<F2>Z\<F2>\<C-U>\<F2>x\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set ts=4
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-H>\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=indent,eol
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Right>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set ts=4
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>é\<F2>\<BS>\<F2>\<CR>\<F2>\<C-D>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<Left>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set list
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("4lgr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<C-N>\<F2>\<C-V>065\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<End>\<F2>日\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<Insert>\<F2>\<C-N>\<F2>\<C-T>\<F2>\<Left>\<F2> \<F2>\<C-V>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set noshowmode
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-D>\<F2>\<Tab>\<F2>\<C-V>065\<F2>Z\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<CR>\<F2>\<C-V>065\<F2>\<C-W>\<F2>\<C-T>\<F2>\<BS>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<BS>\<F2>\<Home>\<F2>x\<F2>\<C-V>\<Tab>\<F2>\<C-R>a\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-D>\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set et sw=4 sts=4
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-O>l\<F2>\<C-R>a\<F2>\<End>\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=indent,eol
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<C-V>065", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set list
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-V>\<Tab>\<F2>\<BS>\<F2>\<Left>\<F2>\<C-D>\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set et sw=4 sts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-H>\<F2>\<C-D>\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set noshowmode
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<End>\<F2>a\<F2>b\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>y\<F2>\<Tab>\<F2>1\<F2>2\<F2>3\<F2>x\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set bs=indent,eol
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<BS>\<F2>\<BS>\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<BS>\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set list
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<BS>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set ts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>Z\<F2>\<C-H>\<F2>\<C-O>l\<F2>\<C-R>a\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set sw=2 sts=-1
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<Del>\<F2>y\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-V>\<Tab>\<F2>\<Right>\<F2>\<Tab>\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=indent,eol
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=indent,eol
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<BS>\<F2>y\<F2>\<End>\<F2>\<Right>\<F2>\<BS>\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set sw=2 sts=-1
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-T>\<F2>a\<F2>b\<F2>\<C-W>\<F2>\<C-O>l\<F2>\<C-N>\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-V>065\<F2>\<C-R>a\<F2>Z\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set ts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-W>\<F2>\<C-D>\<F2>\<C-V>\<Tab>\<F2>\<End>\<F2>\<Del>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>y\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set list
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set et sw=4 sts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-D>\<F2> \<F2>Z\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Tab>\<F2>\<Del>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set ts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<C-V>065", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>é\<F2>a\<F2>b\<F2>\<Right>\<F2>\<BS>\<F2>\<BS>\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set list
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>y\<F2>1\<F2>2\<F2>3\<F2>y\<F2>\<BS>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=indent,eol
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-U>\<F2>\<BS>\<F2> \<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set noshowmode
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Home>\<F2>y\<F2>1\<F2>2\<F2>3\<F2>\<Del>\<F2>日\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set sw=2 sts=-1
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-H>\<F2>\<BS>\<F2>é\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>1\<F2>2\<F2>3\<F2>\<End>\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set ts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<Home>\<F2>\<Del>\<F2>a\<F2>b\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set et sw=4 sts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<BS>\<F2>\<Home>\<F2>\<C-R>a\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set ts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-H>\<F2>\<BS>\<F2>\<Del>\<F2>a\<F2>b\<F2>\<C-W>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set sw=2 sts=-1
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("4lgr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>x\<F2>\<C-N>\<F2>é\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set bs=indent,eol
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2> \<F2>\<CR>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set list
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=indent,eol
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>日\<F2>\<C-R>a\<F2>\<C-D>\<F2>\<End>\<F2>\<C-T>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set sw=2 sts=-1
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>x\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>x\<F2>1\<F2>2\<F2>3\<F2>\<C-T>\<F2>a\<F2>b\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Insert>\<F2>\<C-V>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<CR>\<F2>\<C-V>065\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<Del>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Right>\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<BS>\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set list
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("4lgr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set sw=2 sts=-1
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<Tab>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set noshowmode
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<Insert>\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<BS>\<F2>日\<F2>\<C-V>065\<F2>\<C-R>a\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set ts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-T>\<F2>\<Tab>\<F2>\<C-R>a\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("wgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>x\<F2>y\<F2>a\<F2>b\<F2>\<Home>\<F2>\<Del>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set list
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>日\<F2>\<C-D>\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<Left>\<F2>\<Left>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<BS>\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-R>a\<F2>\<BS>\<F2>\<C-W>\<F2>\<C-T>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set sw=2 sts=-1
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-R>a\<F2> \<F2>\<BS>\<F2>\<BS>\<F2>\<C-U>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set list
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set ts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("wgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-V>065\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set list
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<End>\<F2>日\<F2>\<Right>\<F2>é\<F2>\<BS>\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set et sw=4 sts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$grq", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set bs=indent,eol
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<Insert>\<F2>y\<F2>\<C-V>\<Tab>\<F2>\<C-T>\<F2>\<Right>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set sw=2 sts=-1
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-V>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set et sw=4 sts=4
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>a\<F2>b\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set list
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-U>\<F2>\<Del>\<F2>\<C-O>l\<F2>\<C-V>065\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<BS>\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<BS>\<F2>\<Insert>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set et sw=4 sts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set sw=2 sts=-1
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set bs=indent,eol
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-V>\<Tab>\<F2>1\<F2>2\<F2>3\<F2>\<Del>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set et sw=4 sts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-T>\<F2>\<C-T>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=indent,eol
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-O>l\<F2>\<C-N>\<F2>\<C-R>a\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set bs=
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-V>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-V>\<Tab>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>é\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<CR>\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("5r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set sw=2 sts=-1
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2> \<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-V>\<Tab>\<F2>\<C-R>a\<F2>\<C-H>\<F2>\<C-T>\<F2>\<Tab>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>1\<F2>2\<F2>3\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set noshowmode
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<End>\<F2>\<Left>\<F2>\<BS>\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set list
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Left>\<F2>\<BS>\<F2>\<BS>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set noshowmode
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-W>\<F2>\<C-R>a\<F2>\<Insert>\<F2>\<Tab>\<F2>\<C-D>\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set noshowmode
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("5r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>Z\<F2>\<Tab>\<F2>\<C-T>\<F2>\<C-T>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-O>l\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<C-D>\<F2>\<C-H>\<F2>日\<F2>x\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set et sw=4 sts=4
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-N>\<F2>x\<F2>Z\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set sw=2 sts=-1
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>日\<F2>\<C-W>\<F2>\<Del>\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=indent,eol
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>é\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2> \<F2>\<C-D>\<F2>\<C-R>a\<F2>\<C-V>065\<F2>\<C-V>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-R>a\<F2>\<End>\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<End>\<F2>\<C-V>\<Tab>\<F2>\<CR>\<F2>\<C-O>l\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set et sw=4 sts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-T>\<F2>\<C-V>065\<F2>日\<F2>\<Left>\<F2>y\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>y\<F2> \<F2>\<C-T>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("4lgr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set list
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$grq", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set et sw=4 sts=4
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-O>l\<F2>\<BS>\<F2>\<CR>\<F2>y\<F2>\<C-U>\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<Tab>\<F2> \<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=indent,eol
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>x\<F2>\<C-N>\<F2>日\<F2>\<Left>\<F2>\<Del>\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set list
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-V>\<Tab>\<F2>\<C-V>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<Insert>\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<CR>\<F2>x\<F2>é\<F2>y\<F2>a\<F2>b\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set et sw=4 sts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>a\<F2>b\<F2>\<Left>\<F2>\<C-V>\<Tab>\<F2>\<Insert>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set bs=
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-W>\<F2>\<C-W>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set sw=2 sts=-1
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("5r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set et sw=4 sts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>a\<F2>b\<F2>\<C-T>\<F2>\<C-D>\<F2>\<C-U>\<F2>\<C-D>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<Tab>\<F2>\<Del>\<F2>\<C-V>\<Tab>\<F2>a\<F2>b\<F2>\<C-W>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<Tab>\<F2>\<C-H>\<F2>\<CR>\<F2>\<Home>\<F2>\<C-V>065\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-W>\<F2>\<C-V>065\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set bs=indent,eol
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<BS>\<F2>\<C-R>a\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-V>065\<F2>é\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>a\<F2>b\<F2>\<CR>\<F2>\<BS>\<F2>y\<F2>a\<F2>b\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set bs=
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set ts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>x\<F2>\<C-U>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-R>a\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>Z\<F2>\<C-T>\<F2>\<C-V>\<Tab>\<F2> \<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set list
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2> \<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set bs=
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Insert>\<F2>y\<F2>\<C-T>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set ts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set noshowmode
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-D>\<F2>\<C-U>\<F2>日\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>x\<F2>Z\<F2>Z\<F2>1\<F2>2\<F2>3\<F2>Z\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set list
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-W>\<F2>\<C-T>\<F2>\<C-W>\<F2>\<C-N>\<F2>日\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set bs=indent,eol
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>1\<F2>2\<F2>3\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set noshowmode
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<End>\<F2>Z\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set sw=2 sts=-1
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-O>l\<F2>a\<F2>b\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-U>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set sw=2 sts=-1
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<CR>\<F2>日\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-D>\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>é\<F2>\<C-N>\<F2>\<Right>\<F2>\<End>\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set sw=2 sts=-1
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=indent,eol
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Right>\<F2>\<Home>\<F2>\<End>\<F2>\<Left>\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set et sw=4 sts=4
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<C-V>\<Tab>\<F2>\<C-D>\<F2>日\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-N>\<F2>\<C-T>\<F2>\<Del>\<F2>é\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set sw=2 sts=-1
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set noshowmode
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=indent,eol
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-V>\<Tab>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>Z\<F2>\<C-O>l\<F2>\<C-D>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-U>\<F2>\<Home>\<F2>\<Home>\<F2>\<C-V>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=indent,eol
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>é\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("4lgr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set et sw=4 sts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<End>\<F2>\<End>\<F2>\<Del>\<F2>\<Home>\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<C-U>\<F2>日\<F2>\<C-T>\<F2>\<End>\<F2>é\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set bs=
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Del>\<F2>\<CR>\<F2>\<C-W>\<F2>\<Left>\<F2>\<Home>\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set et sw=4 sts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-U>\<F2>\<Left>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<Home>\<F2>\<C-H>\<F2>é\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-V>065\<F2>\<C-H>\<F2>\<C-V>\<Tab>\<F2>\<C-V>065\<F2>\<C-H>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<BS>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<CR>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set sw=2 sts=-1
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<C-V>065", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2> \<F2>\<C-D>\<F2>\<C-V>065\<F2>\<Tab>\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-W>\<F2>\<C-W>\<F2> \<F2>\<C-R>a\<F2>\<Home>\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>y\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<CR>\<F2>\<C-W>\<F2>\<CR>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>y\<F2>\<BS>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set list
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$grq", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set ts=4
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-H>\<F2>\<End>\<F2>\<C-R>a\<F2>\<BS>\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>1\<F2>2\<F2>3\<F2>\<CR>\<F2>\<C-D>\<F2>\<C-T>\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
set list
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Insert>\<F2>\<C-R>a\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<Insert>\<F2>\<Del>\<F2>\<Tab>\<F2>é\<F2>\<Insert>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<C-T>\<F2>\<Right>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<Del>\<F2>\<C-V>065\<F2>1\<F2>2\<F2>3\<F2> \<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set ts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-U>\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set list
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-H>\<F2> \<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=indent,eol
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-V>\<Tab>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<BS>\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-V>\<Tab>\<F2>\<C-O>l\<F2>\<Home>\<F2>\<BS>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<BS>\<F2>\<C-T>\<F2>\<C-N>\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set et sw=4 sts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set noshowmode
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-H>\<F2>\<C-V>065\<F2>\<C-V>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set et sw=4 sts=4
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<Del>\<F2> \<F2>\<C-D>\<F2>\<C-O>l\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("rx", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set ts=4
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>x\<F2>\<BS>\<F2>\<C-V>\<Tab>\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set bs=indent,eol
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set et sw=4 sts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<C-V>065", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set et sw=4 sts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<C-V>065", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set bs=
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-H>\<F2>a\<F2>b\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<C-U>\<F2>\<C-V>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-R>a\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set list
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<C-W>\<F2>\<C-O>l\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set list
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>é\<F2>\<C-T>\<F2>\<End>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-D>\<F2>日\<F2>\<C-H>\<F2>\<C-W>\<F2>1\<F2>2\<F2>3\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set ts=4
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<Home>\<F2>1\<F2>2\<F2>3\<F2>\<C-H>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr\<C-V>065", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-D>\<F2>\<CR>\<F2>a\<F2>b\<F2>\<Home>\<F2>\<BS>\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set ts=4
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("wgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set list
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2> \<F2>\<C-V>\<Tab>\<F2>\<C-N>\<F2>\<C-V>065\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=indent,eol
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<Insert>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("4lgr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set noshowmode
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-W>\<F2>\<C-T>\<F2> \<F2>y\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=indent,eol
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("AR\<F2>\<C-V>\<Tab>\<F2>\<C-V>\<Tab>\<F2>\<C-V>\<Tab>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-O>l\<F2>\<C-O>l\<F2>1\<F2>2\<F2>3\<F2>\<C-N>\<F2>é\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set et sw=4 sts=4
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-V>\<Tab>\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<C-T>\<F2>Z\<F2>\<C-V>065\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>\<Insert>\<F2>\<C-R>a\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>\<Tab>\<F2>\<CR>\<F2>\<BS>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-R>a\<F2>\<C-W>\<F2>\<C-H>\<F2> \<F2>\<Left>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set bs=indent,eol
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-D>\<F2>\<C-T>\<F2>\<C-U>\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<Right>\<F2>x\<F2> \<F2>\<Del>\<F2>\<Right>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<Right>\<F2>\<BS>\<F2>\<C-O>l\<F2>x\<F2>\<C-H>\<F2>\<C-R>a\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set ts=4
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<End>\<F2>\<Right>\<F2>\<Right>\<F2>y\<F2>\<BS>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set noshowmode
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<C-V>065\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<Insert>\<F2>1\<F2>2\<F2>3\<F2>\<C-D>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2grz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("wgrz", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set noshowmode
call setline(1, ["áb́c", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>é\<F2>\<Home>\<F2>\<End>\<F2>\<C-H>\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
set list
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>日\<F2>a\<F2>b\<F2>\<C-D>\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set sw=2 sts=-1
call setline(1, ["abcdef", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("5r\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["x", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<C-H>\<F2>\<C-H>\<F2>\<C-H>\<F2> \<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set bs=
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2> \<F2>1\<F2>2\<F2>3\<F2>\<End>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set sw=2 sts=-1
call setline(1, ["1234\t5678", "second line", "\tthird"])
normal! gg0
silent call feedkeys("3gR\<F2>日\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("2R\<F2>\<C-D>\<F2>日\<F2>é\<F2>\<Right>\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! j0.
echo getline(1, '$')
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
call setline(1, ["a\tb\tc", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<End>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("jR\<F2>\<Home>\<F2>\<C-H>\<F2>\<C-D>\<F2>日\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set et sw=4 sts=4
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<F2>\<Tab>\<F2>Z\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("4lgr\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
set list
call setline(1, ["\tx\ty", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-W>\<F2>\<C-N>\<F2>a\<F2>b\<F2>é\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set list
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<Tab>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
set bs=indent,eol
call setline(1, ["日本語テキスト", "second line", "\tthird"])
normal! gg0
silent call feedkeys("r\<C-V>\<Tab>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
normal! \<C-R>
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set noshowmode
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<Left>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set ts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("R\<F2>\<C-T>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set bs=
call setline(1, ["one two three four five six", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>\<C-H>\<F2>\<C-H>\<F2>1\<F2>2\<F2>3\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo @.
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set sw=2 sts=-1
call setline(1, ["", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! .
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set list
set sw=2 sts=-1
call setline(1, ["héllo wörld", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gr日", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
set noshowmode
call setline(1, ["  indented line", "second line", "\tthird"])
normal! gg0
silent call feedkeys("0wR\<F2>日\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=indent,eol
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("$R\<F2>1\<F2>2\<F2>3\<F2>\<C-H>\<F2>a\<F2>b\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
normal! u
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set ts=4
call setline(1, ["ab", "", "second line", "\tthird"])
normal! gg0
silent call feedkeys("gR\<Tab>\<F2>\<C-N>\<F2>\<Home>\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getline(1, '$') line('.') col('.')
"---
set nonu noru nosc
let g:all = []
inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>
let @a = 'REG'
set bs=
set bs=indent,eol
call setline(1, ["abc", "def", "second line", "\tthird"])
normal! gg0
silent call feedkeys("lR\<F2>\<Left>\<F2>\<C-O>l\<F2>1\<F2>2\<F2>3\<F2>\<Esc>", 'xt')
echo g:all
echo getline(1, '$') line('.') col('.') mode(1)
echo getpos("'[") getpos("']")
echo getline(1, '$') line('.') col('.')
