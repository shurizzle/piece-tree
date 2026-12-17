call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen 4
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
cclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
wincmd p
cclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
wincmd p
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
wincmd p
cwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
call setqflist([], 'f')
cwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['noise', 'more noise']
cwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['noise', 'more noise']
copen
cwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
vert copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
split
topleft copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
vsplit
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
vsplit
botright copen 3
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
cnext
cnext
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
wincmd p
clast
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
3
exe "normal \<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
4
exe "normal \<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
2
exe "normal \<C-W>\<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
2
.cc
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
exe "normal \<C-W>s"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
exe "normal \<C-W>v"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
cexpr ['b.c:2: new list']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cexpr ['b.c:2: new list']
copen
colder
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
caddexpr ['b.c:4: added']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
call setqflist([], 'a', {'title': 'New title'})
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
call setqflist([{'filename': 'b.c', 'lnum': 2, 'col': 3, 'type': 'W', 'nr': 7, 'text': 'typed'}], 'a')
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
call setqflist([{'filename': 'a.c', 'lnum': 2, 'end_lnum': 4, 'col': 3, 'end_col': 6, 'text': 'range'}, {'filename': 'a.c', 'lnum': 5, 'col': 2, 'vcol': 1, 'type': 'e', 'nr': 12, 'text': 'virt'}, {'filename': 'b.c', 'pattern': '^int b3', 'text': 'pat'}, {'module': 'Mod', 'filename': 'a.c', 'lnum': 1, 'text': 'module'}, {'text': 'only text'}, {'filename': 'b.c', 'lnum': 3, 'text': "multi\n  line\ttab"}])
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
cbottom
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
1
wincmd p
cbottom
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
lopen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
lwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lopen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
lopen
lclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
lopen
wincmd p
lclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
lopen
3
exe "normal \<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
lopen
lnext
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
lopen
lopen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
lopen
echo getloclist(0, {'size': 0}).size
close
echo getloclist(0, {'size': 0}).size
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
lopen
wincmd p
close
echo winnr('$')
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
split
lopen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
wincmd p
lopen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
lopen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
lopen
exe "normal \<C-W>\<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
lopen
call setloclist(0, [], 'a', {'title': 'LL'})
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
lopen
wincmd p
call setloclist(0, [], 'a', {'title': 'LL'})
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
func Tf(info)
  let l = a:info.quickfix ? getqflist({'id': a:info.id, 'items': 0}).items : getloclist(a:info.winid, {'id': a:info.id, 'items': 0}).items
  return map(range(a:info.start_idx - 1, a:info.end_idx - 1), {_, i -> 'T' . i . ' ' . l[i].text})
endfunc
set quickfixtextfunc=Tf
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
func Tf(info)
  let l = a:info.quickfix ? getqflist({'id': a:info.id, 'items': 0}).items : getloclist(a:info.winid, {'id': a:info.id, 'items': 0}).items
  return map(range(a:info.start_idx - 1, a:info.end_idx - 1), {_, i -> 'T' . i . ' ' . l[i].text})
endfunc
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
call setqflist([], 'a', {'quickfixtextfunc': 'Tf'})
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
func Tf(info)
  let l = a:info.quickfix ? getqflist({'id': a:info.id, 'items': 0}).items : getloclist(a:info.winid, {'id': a:info.id, 'items': 0}).items
  return map(range(a:info.start_idx - 1, a:info.end_idx - 1), {_, i -> 'T' . i . ' ' . l[i].text})
endfunc
set quickfixtextfunc=Tf
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
lopen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
func Tf(info)
  let l = a:info.quickfix ? getqflist({'id': a:info.id, 'items': 0}).items : getloclist(a:info.winid, {'id': a:info.id, 'items': 0}).items
  return map(range(a:info.start_idx - 1, a:info.end_idx - 1), {_, i -> 'T' . i . ' ' . l[i].text})
endfunc
set quickfixtextfunc=Tf
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
caddexpr ['b.c:4: added']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
set quickfixtextfunc={i->['lambda']}
cexpr ['a.c:2: x', 'b.c:3: y']
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
set quickfixtextfunc={i->['short']}
cexpr ['a.c:2: x', 'b.c:3: y']
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
set quickfixtextfunc={i->42}
cexpr ['a.c:2: x']
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
au FileType qf echo 'ft' expand('<amatch>')
au BufReadPost quickfix echo 'brp' expand('<amatch>')
au BufWinEnter quickfix echo 'bwe'
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
cclose
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
au QuickFixCmdPost * echo 'post' expand('<amatch>')
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
cexpr ['a.c:1: z']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
setlocal modifiable
call setline(1, 'changed')
cnext
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
echo &l:statusline
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
echo getqflist({'winid': 0}).winid == win_getid() getqflist({'qfbufnr': 0}).qfbufnr == bufnr()
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
cclose
echo getqflist({'qfbufnr': 0}).qfbufnr == bufnr('$')
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
bwipe
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
quit
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
only
cnext
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
set switchbuf=split
copen
3
exe "normal \<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
set switchbuf=useopen
split b.c
wincmd t
copen
4
exe "normal \<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
cdo echo line('.')
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
set nowrap
chistory
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
edit b.c
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
wincmd p
edit b.c
cnext
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
vimgrep /foo/ a.c b.c
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
vimgrep /foo/j a.c b.c
cwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
split
resize 5
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
cclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
split
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
cclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
split
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
resize 3
cclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
split
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
wincmd t
cclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
split
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
wincmd t
resize 2
cclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
split
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
split
cclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
split
split
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
wincmd t
close
cclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
vsplit
vertical resize 20
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
cclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
vsplit
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
wincmd t
vertical resize 10
wincmd b
close
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
split
lexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
resize 4
lopen
lclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
split
resize 4
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
exe "normal \<CR>"
cclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
only
call setqflist([], 'f')
caddexpr ['sub/c.c:1: r']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cprevious
cbottom
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['b.c:2: p', 'a.c:6: q']
wincmd t
wincmd b
4
wincmd p
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cbottom
wincmd b
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd w
2
cexpr ['b.c:2: p', 'a.c:6: q']
cexpr ['b.c:2: p', 'a.c:6: q']
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd t
cprevious
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
caddexpr ['sub/c.c:1: r']
cnext
only
set hidden
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
call setqflist([], 'a', {'title': 'T'})
colder
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
copen
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
close
copen
set hidden
call setqflist([], 'a', {'title': 'T'})
wincmd p
exe "normal \<CR>"
lwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
split
cnext
cexpr ['b.c:2: p', 'a.c:6: q']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
set hidden
wincmd b
close
cnext
cnewer
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
exe "normal \<CR>"
cnext
cexpr ['b.c:2: p', 'a.c:6: q']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
set hidden
lnext
copen 3
copen
wincmd w
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
copen 3
4
cbottom
lclose
4
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cbottom
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
colder
call setqflist([], 'a', {'title': 'T'})
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
exe "normal \<C-W>\<CR>"
split
copen 3
set hidden
wincmd w
split
lexpr ['a.c:7: l1', 'b.c:2: l2']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lwindow
lnext
lnext
only
call setqflist([], 'a', {'title': 'T'})
wincmd b
call setqflist([], 'f')
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd p
only
call setqflist([], 'f')
cclose
wincmd b
cnext
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
caddexpr ['sub/c.c:1: r']
wincmd p
wincmd w
exe "normal \<CR>"
lclose
cnewer
close
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['b.c:2: p', 'a.c:6: q']
exe "normal \<CR>"
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cnewer
cwindow
wincmd t
exe "normal \<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cbottom
cexpr ['b.c:2: p', 'a.c:6: q']
lclose
split
lexpr ['a.c:7: l1', 'b.c:2: l2']
wincmd p
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd b
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
wincmd b
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lnext
exe "normal \<C-W>\<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
only
only
wincmd p
4
lclose
lclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cnext
copen
cexpr ['b.c:2: p', 'a.c:6: q']
lwindow
close
copen 3
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cnext
wincmd p
split
cnewer
set hidden
call setqflist([], 'f')
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cnewer
wincmd t
copen 3
cprevious
exe "normal \<CR>"
close
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
set hidden
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen
wincmd p
caddexpr ['sub/c.c:1: r']
call setqflist([], 'f')
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
split
caddexpr ['sub/c.c:1: r']
lopen
split
cexpr ['b.c:2: p', 'a.c:6: q']
close
lwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
set hidden
cclose
wincmd b
call setqflist([], 'f')
cnewer
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
close
lwindow
set hidden
split
wincmd w
wincmd b
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd w
cnewer
copen
close
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
2
caddexpr ['sub/c.c:1: r']
2
colder
wincmd t
2
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
caddexpr ['sub/c.c:1: r']
cnext
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lclose
close
only
lclose
call setqflist([], 'f')
cwindow
caddexpr ['sub/c.c:1: r']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
caddexpr ['sub/c.c:1: r']
call setqflist([], 'f')
lexpr ['a.c:7: l1', 'b.c:2: l2']
copen 3
cprevious
cclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cwindow
cwindow
call setqflist([], 'f')
copen
wincmd t
copen
cexpr ['b.c:2: p', 'a.c:6: q']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cnext
cprevious
cbottom
caddexpr ['sub/c.c:1: r']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lclose
cnewer
lnext
cwindow
lclose
lclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
split
set hidden
lclose
exe "normal \<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
4
exe "normal \<C-W>\<CR>"
lnext
wincmd t
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
colder
wincmd b
wincmd b
cbottom
copen
lnext
wincmd p
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd w
caddexpr ['sub/c.c:1: r']
lwindow
cprevious
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cprevious
call setqflist([], 'a', {'title': 'T'})
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
split
lwindow
set hidden
2
wincmd w
lexpr ['a.c:7: l1', 'b.c:2: l2']
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
copen
wincmd p
lopen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
set hidden
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd t
exe "normal \<C-W>\<CR>"
split
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd w
close
lexpr ['a.c:7: l1', 'b.c:2: l2']
cnext
4
caddexpr ['sub/c.c:1: r']
exe "normal \<C-W>\<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd t
cnext
split
4
copen
wincmd p
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
only
caddexpr ['sub/c.c:1: r']
colder
exe "normal \<CR>"
4
wincmd w
cclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lnext
lopen
set hidden
lwindow
call setqflist([], 'a', {'title': 'T'})
cclose
lnext
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
call setqflist([], 'f')
cwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
copen 3
set hidden
lnext
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd w
only
cprevious
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
copen
close
call setqflist([], 'a', {'title': 'T'})
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
only
lexpr ['a.c:7: l1', 'b.c:2: l2']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
set hidden
call setqflist([], 'a', {'title': 'T'})
only
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lclose
lexpr ['a.c:7: l1', 'b.c:2: l2']
call setqflist([], 'f')
call setqflist([], 'f')
cexpr ['b.c:2: p', 'a.c:6: q']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
2
split
cclose
wincmd p
lwindow
cnewer
cbottom
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
only
exe "normal \<CR>"
call setqflist([], 'a', {'title': 'T'})
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
only
lwindow
wincmd b
cbottom
set hidden
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd p
lnext
split
wincmd b
copen
colder
2
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
call setqflist([], 'a', {'title': 'T'})
lnext
copen
lclose
lwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
caddexpr ['sub/c.c:1: r']
only
caddexpr ['sub/c.c:1: r']
lopen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd w
lwindow
cprevious
exe "normal \<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:7: l1', 'b.c:2: l2']
wincmd p
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cnewer
copen 3
call setqflist([], 'a', {'title': 'T'})
lexpr ['a.c:7: l1', 'b.c:2: l2']
exe "normal \<CR>"
close
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['b.c:2: p', 'a.c:6: q']
close
cnext
cwindow
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cwindow
lopen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lclose
copen 3
close
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cprevious
cexpr ['b.c:2: p', 'a.c:6: q']
colder
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
split
lexpr ['a.c:7: l1', 'b.c:2: l2']
cprevious
cnewer
colder
colder
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lnext
cnext
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['b.c:2: p', 'a.c:6: q']
set hidden
exe "normal \<C-W>\<CR>"
call setqflist([], 'a', {'title': 'T'})
wincmd b
lopen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
close
cexpr ['b.c:2: p', 'a.c:6: q']
cbottom
colder
cclose
wincmd w
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd p
call setqflist([], 'f')
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:7: l1', 'b.c:2: l2']
lopen
colder
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
2
only
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cwindow
only
close
cnext
only
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
set hidden
cprevious
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
call setqflist([], 'a', {'title': 'T'})
lnext
only
close
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd t
call setqflist([], 'a', {'title': 'T'})
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cbottom
caddexpr ['sub/c.c:1: r']
cclose
lexpr ['a.c:7: l1', 'b.c:2: l2']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
copen
2
exe "normal \<CR>"
copen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd w
cbottom
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lwindow
cnext
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd w
lclose
cbottom
wincmd t
lclose
exe "normal \<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lclose
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
call setqflist([], 'f')
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd w
copen 3
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
caddexpr ['sub/c.c:1: r']
close
copen 3
lexpr ['a.c:7: l1', 'b.c:2: l2']
lnext
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cprevious
exe "normal \<C-W>\<CR>"
wincmd b
colder
cbottom
lwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
colder
cclose
copen
copen
caddexpr ['sub/c.c:1: r']
copen 3
lnext
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
2
colder
wincmd t
wincmd p
colder
wincmd p
cwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
copen 3
colder
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd t
cbottom
cprevious
lwindow
caddexpr ['sub/c.c:1: r']
2
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
call setqflist([], 'f')
exe "normal \<C-W>\<CR>"
wincmd b
exe "normal \<CR>"
cnewer
cprevious
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
close
lwindow
lnext
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cnext
cnewer
cwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cwindow
cexpr ['b.c:2: p', 'a.c:6: q']
wincmd t
cwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
only
4
colder
set hidden
cnext
wincmd p
set hidden
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cclose
colder
lclose
colder
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
call setqflist([], 'a', {'title': 'T'})
copen 3
lnext
cnext
colder
cbottom
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
2
only
caddexpr ['sub/c.c:1: r']
2
cwindow
cnext
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
copen
caddexpr ['sub/c.c:1: r']
cnext
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cwindow
cprevious
close
call setqflist([], 'f')
cwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cwindow
copen
4
copen
lnext
cexpr ['b.c:2: p', 'a.c:6: q']
caddexpr ['sub/c.c:1: r']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd b
wincmd b
call setqflist([], 'f')
call setqflist([], 'f')
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cbottom
split
cexpr ['b.c:2: p', 'a.c:6: q']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cwindow
split
set hidden
exe "normal \<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lclose
cexpr ['b.c:2: p', 'a.c:6: q']
lopen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:7: l1', 'b.c:2: l2']
call setqflist([], 'f')
colder
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cbottom
exe "normal \<C-W>\<CR>"
split
lexpr ['a.c:7: l1', 'b.c:2: l2']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lnext
lopen
call setqflist([], 'a', {'title': 'T'})
lwindow
lopen
close
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cclose
cexpr ['b.c:2: p', 'a.c:6: q']
colder
lexpr ['a.c:7: l1', 'b.c:2: l2']
call setqflist([], 'a', {'title': 'T'})
2
caddexpr ['sub/c.c:1: r']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
copen 3
close
lexpr ['a.c:7: l1', 'b.c:2: l2']
set hidden
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
exe "normal \<C-W>\<CR>"
lwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lnext
wincmd w
close
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cclose
exe "normal \<C-W>\<CR>"
call setqflist([], 'f')
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cnext
cprevious
cexpr ['b.c:2: p', 'a.c:6: q']
cwindow
exe "normal \<CR>"
set hidden
wincmd t
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
close
cprevious
close
wincmd t
call setqflist([], 'f')
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd t
copen
wincmd p
lexpr ['a.c:7: l1', 'b.c:2: l2']
colder
lclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd b
copen
caddexpr ['sub/c.c:1: r']
4
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
only
copen
cclose
exe "normal \<C-W>\<CR>"
cnewer
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lopen
only
lopen
lopen
cprevious
lexpr ['a.c:7: l1', 'b.c:2: l2']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd p
only
wincmd p
lclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cwindow
cnext
wincmd b
copen
lclose
split
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
split
call setqflist([], 'a', {'title': 'T'})
4
copen 3
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
copen 3
exe "normal \<CR>"
4
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
cnext
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
colder
wincmd b
exe "normal \<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
set hidden
cnext
exe "normal \<C-W>\<CR>"
wincmd w
colder
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
2
copen 3
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
copen 3
4
cprevious
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cnext
cclose
copen 3
cwindow
cexpr ['b.c:2: p', 'a.c:6: q']
split
4
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lclose
split
cexpr ['b.c:2: p', 'a.c:6: q']
caddexpr ['sub/c.c:1: r']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lnext
lnext
exe "normal \<C-W>\<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
call setqflist([], 'f')
close
cnewer
lclose
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
exe "normal \<C-W>\<CR>"
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
wincmd t
2
cwindow
call setqflist([], 'f')
cbottom
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
set hidden
split
only
wincmd p
lclose
lopen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd w
lwindow
set hidden
only
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cexpr ['b.c:2: p', 'a.c:6: q']
caddexpr ['sub/c.c:1: r']
cclose
wincmd b
exe "normal \<CR>"
wincmd p
exe "normal \<C-W>\<CR>"
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cnewer
wincmd p
split
call setqflist([], 'f')
lclose
close
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
split
cwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
4
cbottom
cprevious
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
set hidden
lopen
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
lexpr ['a.c:7: l1', 'b.c:2: l2']
set hidden
exe "normal \<CR>"
exe "normal \<CR>"
exe "normal \<C-W>\<CR>"
cwindow
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
call setqflist([], 'f')
copen 3
cnext
call setqflist([], 'f')
wincmd p
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd p
lclose
copen 3
colder
wincmd t
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
2
copen 3
wincmd b
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
cbottom
wincmd w
2
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd w
copen 3
cbottom
exe "normal \<CR>"
lnext
cprevious
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
"---
call mkdir('sub', 'p') | call writefile(['int a1;', 'int a2 = foo;', '  int a3;', 'int a4 = foo;', 'int a5;', '	int a6;', 'int a7 = foo;', 'int a8;', 'int a9 = bar;', 'int a10;'], 'a.c') | call writefile(['int b1 = foo;', 'int b2;', 'int b3 = bar;', 'int b4 = foo;', 'int b5;', 'int b6;'], 'b.c') | call writefile(['int c1;', 'int c2 = foo;', 'int c3;'], 'sub/c.c') | call writefile(['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth'], 'errs.txt') | call writefile(['Error 12 in a.c line 3', '  more text', '  end', 'W: b.c line 2', 'x'], 'multi.txt')
e a.c
wincmd p
cexpr ['a.c:2:5: error: first', 'a.c:4: warning: second', 'noise line', 'b.c:3:1: third', 'sub/c.c:2: fourth']
close
echo winnr() winnr('$') bufname() &buftype (&filetype == 'qf' ? 'qf' : '-') line('.') col('.') | echo map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w), getwinvar(w, '&buftype'), getwinvar(w, '&winfixheight'), getwinvar(w, 'quickfix_title', '-'), getwininfo(win_getid(w))[0].quickfix, getwininfo(win_getid(w))[0].loclist, win_gettype(w)]}) | for b in filter(range(1, bufnr('$')), {_, b -> bufexists(b) && getbufvar(b, '&buftype') == 'quickfix'}) | echo b buflisted(b) getbufvar(b, '&modifiable') getbufvar(b, '&bufhidden') getbufline(b, 1, '$') | endfor | echo getqflist({'winid': 0}).winid == 0 getqflist({'qfbufnr': 0}).qfbufnr == 0
