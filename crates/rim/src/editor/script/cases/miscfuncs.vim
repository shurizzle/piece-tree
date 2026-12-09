try | echo 'last_buffer_nr()' string(last_buffer_nr()) | catch | echo 'last_buffer_nr()' v:exception | endtry
try | echo 'buffer_exists(1)' string(buffer_exists(1)) | catch | echo 'buffer_exists(1)' v:exception | endtry
try | echo 'buffer_exists(2)' string(buffer_exists(2)) | catch | echo 'buffer_exists(2)' v:exception | endtry
try | echo 'buffer_name()' string(buffer_name()) | catch | echo 'buffer_name()' v:exception | endtry
try | echo 'buffer_number()' string(buffer_number()) | catch | echo 'buffer_number()' v:exception | endtry
try | echo 'buffer_name(1)' string(buffer_name(1)) | catch | echo 'buffer_name(1)' v:exception | endtry
try | echo 'buffer_number(''%'')' string(buffer_number('%')) | catch | echo 'buffer_number(''%'')' v:exception | endtry
try | echo 'buffer_number(''nosuch'')' string(buffer_number('nosuch')) | catch | echo 'buffer_number(''nosuch'')' v:exception | endtry
"---
new
file one
new
file two
bwipe
try | echo 'last_buffer_nr()' string(last_buffer_nr()) | catch | echo 'last_buffer_nr()' v:exception | endtry
try | echo 'buffer_exists(3)' string(buffer_exists(3)) | catch | echo 'buffer_exists(3)' v:exception | endtry
try | echo 'buffer_name(2)' string(buffer_name(2)) | catch | echo 'buffer_name(2)' v:exception | endtry
try | echo 'buffer_number(''$'')' string(buffer_number('$')) | catch | echo 'buffer_number(''$'')' v:exception | endtry
"---
badd x
badd y
bwipe y
try | echo 'last_buffer_nr()' string(last_buffer_nr()) | catch | echo 'last_buffer_nr()' v:exception | endtry
try | echo 'buffer_exists(2)' string(buffer_exists(2)) | catch | echo 'buffer_exists(2)' v:exception | endtry
"---
try | echo 'buffer_exists([])' string(buffer_exists([])) | catch | echo 'buffer_exists([])' v:exception | endtry
try | echo 'buffer_name([])' string(buffer_name([])) | catch | echo 'buffer_name([])' v:exception | endtry
try | echo 'buffer_number({})' string(buffer_number({})) | catch | echo 'buffer_number({})' v:exception | endtry
try | echo 'buffer_number(1, 2)' string(buffer_number(1, 2)) | catch | echo 'buffer_number(1, 2)' v:exception | endtry
"---
try | echo 'getwinpos()' string(getwinpos()) | catch | echo 'getwinpos()' v:exception | endtry
try | echo 'getwinpos(100)' string(getwinpos(100)) | catch | echo 'getwinpos(100)' v:exception | endtry
try | echo 'getwinpos(''x'')' string(getwinpos('x')) | catch | echo 'getwinpos(''x'')' v:exception | endtry
try | echo 'getwinposx()' string(getwinposx()) | catch | echo 'getwinposx()' v:exception | endtry
try | echo 'getwinposy()' string(getwinposy()) | catch | echo 'getwinposy()' v:exception | endtry
try | echo 'foreground()' string(foreground()) | catch | echo 'foreground()' v:exception | endtry
try | echo 'windowsversion()' string(windowsversion()) | catch | echo 'windowsversion()' v:exception | endtry
"---
try | echo 'gettext(''hello'')' string(gettext('hello')) | catch | echo 'gettext(''hello'')' v:exception | endtry
try | echo 'gettext(''E37: No write since last change'')' string(gettext('E37: No write since last change')) | catch | echo 'gettext(''E37: No write since last change'')' v:exception | endtry
try | echo 'gettext('''')' string(gettext('')) | catch | echo 'gettext('''')' v:exception | endtry
try | echo 'gettext(1)' string(gettext(1)) | catch | echo 'gettext(1)' v:exception | endtry
try | echo 'gettext([])' string(gettext([])) | catch | echo 'gettext([])' v:exception | endtry
try | echo 'gettext(v:null)' string(gettext(v:null)) | catch | echo 'gettext(v:null)' v:exception | endtry
"---
try | echo 'did_filetype()' string(did_filetype()) | catch | echo 'did_filetype()' v:exception | endtry
"---
setf c
try | echo 'did_filetype()' string(did_filetype()) | catch | echo 'did_filetype()' v:exception | endtry
"---
au FileType * let g:d = did_filetype()
setf c
echo g:d did_filetype()
"---
au BufNewFile * let g:d = did_filetype()
au FileType * let g:f = did_filetype()
set ft=vim
echo g:f did_filetype()
"---
au FileType * setf other | let g:d = &ft
set ft=c
echo g:d
"---
try | echo 'diff_filler(1)' string(diff_filler(1)) | catch | echo 'diff_filler(1)' v:exception | endtry
try | echo 'diff_filler(''.'')' string(diff_filler('.')) | catch | echo 'diff_filler(''.'')' v:exception | endtry
try | echo 'diff_filler(''$'')' string(diff_filler('$')) | catch | echo 'diff_filler(''$'')' v:exception | endtry
try | echo 'diff_filler(99)' string(diff_filler(99)) | catch | echo 'diff_filler(99)' v:exception | endtry
try | echo 'diff_filler(-1)' string(diff_filler(-1)) | catch | echo 'diff_filler(-1)' v:exception | endtry
try | echo 'diff_filler([])' string(diff_filler([])) | catch | echo 'diff_filler([])' v:exception | endtry
try | echo 'diff_filler(''x'')' string(diff_filler('x')) | catch | echo 'diff_filler(''x'')' v:exception | endtry
"---
try | echo 'swapname(''%'')' string(swapname('%')) | catch | echo 'swapname(''%'')' v:exception | endtry
try | echo 'swapname(1)' string(swapname(1)) | catch | echo 'swapname(1)' v:exception | endtry
try | echo 'swapname(99)' string(swapname(99)) | catch | echo 'swapname(99)' v:exception | endtry
try | echo 'swapname([])' string(swapname([])) | catch | echo 'swapname([])' v:exception | endtry
try | echo 'swapname(''nosuch'')' string(swapname('nosuch')) | catch | echo 'swapname(''nosuch'')' v:exception | endtry
"---
try | echo 'sort(items(swapinfo(''nosuch'')))' string(sort(items(swapinfo('nosuch')))) | catch | echo 'sort(items(swapinfo(''nosuch'')))' v:exception | endtry
try | echo 'sort(items(swapinfo(''.'')))' string(sort(items(swapinfo('.')))) | catch | echo 'sort(items(swapinfo(''.'')))' v:exception | endtry
try | echo 'swapinfo([])' string(swapinfo([])) | catch | echo 'swapinfo([])' v:exception | endtry
"---
call writefile([], 'empty')
echo swapinfo('empty')
"---
call writefile(['x'], 'short')
echo swapinfo('short')
"---
call writefile(repeat(['abcdefghij'], 200), 'text')
echo swapinfo('text')
"---
let l = repeat([0], 1048)
let l[0:1] = [char2nr('b'), char2nr('0')]
let l[2:8] = str2list('VIM 3.0')
let l[16:19] = [0x10, 0x20, 0x30, 0x40]
let l[20:23] = [7, 0, 1, 0]
let l[24:27] = [0, 0, 0, 0]
let l[28:31] = [117, 115, 101, 114]
let l[68:71] = [104, 111, 115, 116]
let l[108:113] = str2list('/a/b.c')
let l[1008:1015] = [0x33, 0x32, 0x31, 0x30, 0, 0, 0, 0]
let l[1016:1019] = [0x23, 0x22, 0x21, 0x20]
let l[1020:1021] = [0x13, 0x12]
let l[1022] = 0x55
call writefile(list2blob(l), 'sw')
echo sort(items(swapinfo('sw')))
"---
let l = repeat([0], 1048)
let l[0:1] = [char2nr('b'), char2nr('0')]
let l[2:8] = str2list('VIM 3.0')
let l[16:19] = [0x10, 0x20, 0x30, 0x40]
let l[20:23] = [7, 0, 1, 0]
let l[24:27] = [0, 0, 0, 0]
let l[28:31] = [117, 115, 101, 114]
let l[68:71] = [104, 111, 115, 116]
let l[108:113] = str2list('/a/b.c')
let l[1008:1015] = [0x33, 0x32, 0x31, 0x30, 0, 0, 0, 0]
let l[1016:1019] = [0x23, 0x22, 0x21, 0x20]
let l[1020:1021] = [0x13, 0x12]
let l[1022] = 0x55
let l[1007] = 0x55
call writefile(list2blob(l), 'sw')
echo sort(items(swapinfo('sw')))
"---
let l = repeat([0], 1048)
let l[0:1] = [char2nr('b'), char2nr('0')]
let l[2:8] = str2list('VIM 3.0')
let l[16:19] = [0x10, 0x20, 0x30, 0x40]
let l[20:23] = [7, 0, 1, 0]
let l[24:27] = [0, 0, 0, 0]
let l[28:31] = [117, 115, 101, 114]
let l[68:71] = [104, 111, 115, 116]
let l[108:113] = str2list('/a/b.c')
let l[1008:1015] = [0x33, 0x32, 0x31, 0x30, 0, 0, 0, 0]
let l[1016:1019] = [0x23, 0x22, 0x21, 0x20]
let l[1020:1021] = [0x13, 0x12]
let l[1022] = 0x55
let l[1022] = 0x54
call writefile(list2blob(l), 'sw')
echo sort(items(swapinfo('sw')))
"---
let l = repeat([0], 1048)
let l[0:1] = [char2nr('b'), char2nr('0')]
let l[2:8] = str2list('VIM 3.0')
let l[16:19] = [0x10, 0x20, 0x30, 0x40]
let l[20:23] = [7, 0, 1, 0]
let l[24:27] = [0, 0, 0, 0]
let l[28:31] = [117, 115, 101, 114]
let l[68:71] = [104, 111, 115, 116]
let l[108:113] = str2list('/a/b.c')
let l[1008:1015] = [0x33, 0x32, 0x31, 0x30, 0, 0, 0, 0]
let l[1016:1019] = [0x23, 0x22, 0x21, 0x20]
let l[1020:1021] = [0x13, 0x12]
let l[1022] = 0x55
let l[0] = char2nr('c')
call writefile(list2blob(l), 'sw')
echo sort(items(swapinfo('sw')))
"---
let l = repeat([0], 1048)
let l[0:1] = [char2nr('b'), char2nr('0')]
let l[2:8] = str2list('VIM 3.0')
let l[16:19] = [0x10, 0x20, 0x30, 0x40]
let l[20:23] = [7, 0, 1, 0]
let l[24:27] = [0, 0, 0, 0]
let l[28:31] = [117, 115, 101, 114]
let l[68:71] = [104, 111, 115, 116]
let l[108:113] = str2list('/a/b.c')
let l[1008:1015] = [0x33, 0x32, 0x31, 0x30, 0, 0, 0, 0]
let l[1016:1019] = [0x23, 0x22, 0x21, 0x20]
let l[1020:1021] = [0x13, 0x12]
let l[1022] = 0x55
call writefile(list2blob(l[:1020]), 'sw')
echo sort(items(swapinfo('sw')))
"---
let l = repeat([0], 1048)
let l[0:1] = [char2nr('b'), char2nr('0')]
let l[2:8] = str2list('VIM 3.0')
let l[16:19] = [0x10, 0x20, 0x30, 0x40]
let l[20:23] = [7, 0, 1, 0]
let l[24:27] = [0, 0, 0, 0]
let l[28:31] = [117, 115, 101, 114]
let l[68:71] = [104, 111, 115, 116]
let l[108:113] = str2list('/a/b.c')
let l[1008:1015] = [0x33, 0x32, 0x31, 0x30, 0, 0, 0, 0]
let l[1016:1019] = [0x23, 0x22, 0x21, 0x20]
let l[1020:1021] = [0x13, 0x12]
let l[1022] = 0x55
let l[28:67] = repeat([120], 40)
call writefile(list2blob(l), 'sw')
echo sort(items(swapinfo('sw')))
"---
call writefile(['a', 'b'], 'x')
echo filecopy('x', 'y') readfile('y') filecopy('x', 'y') filecopy('nosuch', 'z') filecopy('.', 'd') filereadable('z') isdirectory('d')
"---
call writefile(['a'], 'x')
call writefile(['old'], 'y')
echo filecopy('x', 'y') readfile('y')
"---
call writefile(['a'], 'x')
call system('ln -s x lnk')
echo filecopy('lnk', 'lnk2') resolve('lnk2') readfile('lnk2') getftype('lnk2')
"---
call system('ln -s nowhere dangling')
echo filecopy('dangling', 'd2') getftype('d2') resolve('d2')
"---
call writefile(['a'], 'x')
call setfperm('x', 'rwx------')
echo filecopy('x', 'y') getfperm('y')
"---
try | echo 'filecopy(1, ''a'')' string(filecopy(1, 'a')) | catch | echo 'filecopy(1, ''a'')' v:exception | endtry
try | echo 'filecopy(''a'', 2)' string(filecopy('a', 2)) | catch | echo 'filecopy(''a'', 2)' v:exception | endtry
try | echo 'filecopy([], [])' string(filecopy([], [])) | catch | echo 'filecopy([], [])' v:exception | endtry
try | echo 'filecopy('''', ''a'')' string(filecopy('', 'a')) | catch | echo 'filecopy('''', ''a'')' v:exception | endtry
"---
call writefile(['a'], 'x')
try | sandbox echo filecopy('x', 'y') | catch | echo v:exception | endtry
echo filereadable('y')
"---
call mkdir('sub')
call writefile(['a'], 'x')
echo filecopy('x', 'sub/') filecopy('x', 'nodir/y')
"---
try | echo 'undofile('''')' string(undofile('')) | catch | echo 'undofile('''')' v:exception | endtry
try | echo 'undofile([])' string(undofile([])) | catch | echo 'undofile([])' v:exception | endtry
"---
set undodir=.
echo undofile('foo') ==# getcwd() . '/.foo.un~'
echo undofile('a/b') ==# getcwd() . '/a/.b.un~'
echo undofile('/x/y') undofile('/')
"---
set undodir=udir
echo isdirectory('udir')
let u = undofile('f')
echo isdirectory('udir') u ==# 'udir/' . substitute(getcwd() . '/f', '/', '%', 'g')
"---
set undodir=udir//
let u = undofile('f')
echo u ==# 'udir/' . substitute(getcwd() . '/f', '/', '%', 'g')
"---
call mkdir('u2')
set undodir=u1,u2,u3
let u = undofile('f')
echo isdirectory('u1') isdirectory('u3') u ==# 'u2/' . substitute(getcwd() . '/f', '/', '%', 'g')
"---
set undodir=u1,u2
let u = undofile('f')
echo isdirectory('u1') isdirectory('u2') u ==# 'u2/' . substitute(getcwd() . '/f', '/', '%', 'g')
"---
set undodir=u1,.,u2
echo undofile('f') ==# getcwd() . '/.f.un~' isdirectory('u2')
"---
set undodir=
echo string(undofile('f'))
"---
set undodir=/
echo undofile('/a/b')
"---
call writefile(['a'], 'target')
call system('ln -s target lnk')
set undodir=.
echo undofile('lnk') ==# getcwd() . '/.target.un~'
"---
call mkdir('d')
call writefile(['a'], 'd/t')
call system('ln -s d/t lnk')
set undodir=.
echo undofile('lnk') ==# getcwd() . '/d/.t.un~'
"---
call system('ln -s l2 l1')
call system('ln -s l1 l2')
set undodir=.
echo undofile('l1') ==# getcwd() . '/.l1.un~'
"---
echo &undodir =~# 'nvim/undo//$' || &undodir =~# 'rim/undo//$'
set udir=x
echo &udir
"---
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x2600, 0x2601, 2]])' string(setcellwidths([[0x2600, 0x2601, 2]])) | catch | echo 'setcellwidths([[0x2600, 0x2601, 2]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
try | echo 'strwidth(''\u2600\u2601\u2602'')' string(strwidth('\u2600\u2601\u2602')) | catch | echo 'strwidth(''\u2600\u2601\u2602'')' v:exception | endtry
try | echo 'strdisplaywidth(''a\u2600'')' string(strdisplaywidth('a\u2600')) | catch | echo 'strdisplaywidth(''a\u2600'')' v:exception | endtry
try | echo 'strchars(''\u2600'')' string(strchars('\u2600')) | catch | echo 'strchars(''\u2600'')' v:exception | endtry
"---
try | echo 'setcellwidths([[0x2601, 0x2601, 2], [0x2600, 0x2600, 1]])' string(setcellwidths([[0x2601, 0x2601, 2], [0x2600, 0x2600, 1]])) | catch | echo 'setcellwidths([[0x2601, 0x2601, 2], [0x2600, 0x2600, 1]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
try | echo 'strwidth(''\u2600\u2601'')' string(strwidth('\u2600\u2601')) | catch | echo 'strwidth(''\u2600\u2601'')' v:exception | endtry
"---
try | echo 'setcellwidths([[0x3042, 0x3042, 1]])' string(setcellwidths([[0x3042, 0x3042, 1]])) | catch | echo 'setcellwidths([[0x3042, 0x3042, 1]])' v:exception | endtry
try | echo 'strwidth(''\u3042\u3044'')' string(strwidth('\u3042\u3044')) | catch | echo 'strwidth(''\u3042\u3044'')' v:exception | endtry
try | echo 'strwidth(''\u4e00'')' string(strwidth('\u4e00')) | catch | echo 'strwidth(''\u4e00'')' v:exception | endtry
try | echo 'setcellwidths([])' string(setcellwidths([])) | catch | echo 'setcellwidths([])' v:exception | endtry
try | echo 'strwidth(''\u3042'')' string(strwidth('\u3042')) | catch | echo 'strwidth(''\u3042'')' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0xe9, 0xe9, 2]])' string(setcellwidths([[0xe9, 0xe9, 2]])) | catch | echo 'setcellwidths([[0xe9, 0xe9, 2]])' v:exception | endtry
try | echo 'strwidth(''\u00e9'')' string(strwidth('\u00e9')) | catch | echo 'strwidth(''\u00e9'')' v:exception | endtry
try | echo 'strwidth(''e\u0301'')' string(strwidth('e\u0301')) | catch | echo 'strwidth(''e\u0301'')' v:exception | endtry
try | echo 'strwidth(''\u0301'')' string(strwidth('\u0301')) | catch | echo 'strwidth(''\u0301'')' v:exception | endtry
"---
try | echo 'setcellwidths([[0x301, 0x301, 2]])' string(setcellwidths([[0x301, 0x301, 2]])) | catch | echo 'setcellwidths([[0x301, 0x301, 2]])' v:exception | endtry
try | echo 'strwidth(''e\u0301'')' string(strwidth('e\u0301')) | catch | echo 'strwidth(''e\u0301'')' v:exception | endtry
try | echo 'strwidth(''\u0301'')' string(strwidth('\u0301')) | catch | echo 'strwidth(''\u0301'')' v:exception | endtry
"---
try | echo 'setcellwidths([[0x80, 0x9f, 2]])' string(setcellwidths([[0x80, 0x9f, 2]])) | catch | echo 'setcellwidths([[0x80, 0x9f, 2]])' v:exception | endtry
try | echo 'strwidth(''\u0085'')' string(strwidth('\u0085')) | catch | echo 'strwidth(''\u0085'')' v:exception | endtry
try | echo 'strwidth(''\u00a0'')' string(strwidth('\u00a0')) | catch | echo 'strwidth(''\u00a0'')' v:exception | endtry
try | echo 'setcellwidths([[0x200b, 0x200b, 2]])' string(setcellwidths([[0x200b, 0x200b, 2]])) | catch | echo 'setcellwidths([[0x200b, 0x200b, 2]])' v:exception | endtry
try | echo 'strwidth(''\u200b'')' string(strwidth('\u200b')) | catch | echo 'strwidth(''\u200b'')' v:exception | endtry
try | echo 'strwidth(''\ufeff'')' string(strwidth('\ufeff')) | catch | echo 'strwidth(''\ufeff'')' v:exception | endtry
"---
try | echo 'setcellwidths([[0x1f600, 0x1f64f, 1]])' string(setcellwidths([[0x1f600, 0x1f64f, 1]])) | catch | echo 'setcellwidths([[0x1f600, 0x1f64f, 1]])' v:exception | endtry
try | echo 'strwidth(''\U0001f600'')' string(strwidth('\U0001f600')) | catch | echo 'strwidth(''\U0001f600'')' v:exception | endtry
try | echo 'strwidth(''\U0001f650'')' string(strwidth('\U0001f650')) | catch | echo 'strwidth(''\U0001f650'')' v:exception | endtry
"---
try | echo 'setcellwidths(0)' string(setcellwidths(0)) | catch | echo 'setcellwidths(0)' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths(''x'')' string(setcellwidths('x')) | catch | echo 'setcellwidths(''x'')' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths({})' string(setcellwidths({})) | catch | echo 'setcellwidths({})' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([1])' string(setcellwidths([1])) | catch | echo 'setcellwidths([1])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[]])' string(setcellwidths([[]])) | catch | echo 'setcellwidths([[]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x100]])' string(setcellwidths([[0x100]])) | catch | echo 'setcellwidths([[0x100]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x100, 0x101]])' string(setcellwidths([[0x100, 0x101]])) | catch | echo 'setcellwidths([[0x100, 0x101]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x100, 0x101, 1, 4]])' string(setcellwidths([[0x100, 0x101, 1, 4]])) | catch | echo 'setcellwidths([[0x100, 0x101, 1, 4]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x100, ''x'', 1]])' string(setcellwidths([[0x100, 'x', 1]])) | catch | echo 'setcellwidths([[0x100, ''x'', 1]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x100, 0x101, 1.0]])' string(setcellwidths([[0x100, 0x101, 1.0]])) | catch | echo 'setcellwidths([[0x100, 0x101, 1.0]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x7f, 0x101, 1]])' string(setcellwidths([[0x7f, 0x101, 1]])) | catch | echo 'setcellwidths([[0x7f, 0x101, 1]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x100, 0xff, 1]])' string(setcellwidths([[0x100, 0xff, 1]])) | catch | echo 'setcellwidths([[0x100, 0xff, 1]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x100, 0x101, 0]])' string(setcellwidths([[0x100, 0x101, 0]])) | catch | echo 'setcellwidths([[0x100, 0x101, 0]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x100, 0x101, 3]])' string(setcellwidths([[0x100, 0x101, 3]])) | catch | echo 'setcellwidths([[0x100, 0x101, 3]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x100, 0x110, 1], [0x105, 0x120, 2]])' string(setcellwidths([[0x100, 0x110, 1], [0x105, 0x120, 2]])) | catch | echo 'setcellwidths([[0x100, 0x110, 1], [0x105, 0x120, 2]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x200, 0x210, 1], [0x100, 0x200, 2]])' string(setcellwidths([[0x200, 0x210, 1], [0x100, 0x200, 2]])) | catch | echo 'setcellwidths([[0x200, 0x210, 1], [0x100, 0x200, 2]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x100, 0x101, 1], ''x''])' string(setcellwidths([[0x100, 0x101, 1], 'x'])) | catch | echo 'setcellwidths([[0x100, 0x101, 1], ''x''])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x100, 0x101, 1], [-1, 2, 1]])' string(setcellwidths([[0x100, 0x101, 1], [-1, 2, 1]])) | catch | echo 'setcellwidths([[0x100, 0x101, 1], [-1, 2, 1]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x100, 0x101, 1], [0x200, 0x101, 1]])' string(setcellwidths([[0x100, 0x101, 1], [0x200, 0x101, 1]])) | catch | echo 'setcellwidths([[0x100, 0x101, 1], [0x200, 0x101, 1]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([v:null])' string(setcellwidths([v:null])) | catch | echo 'setcellwidths([v:null])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths(v:null)' string(setcellwidths(v:null)) | catch | echo 'setcellwidths(v:null)' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x100, 0x101, 1]] + [[0x100, 0x101, 1]])' string(setcellwidths([[0x100, 0x101, 1]] + [[0x100, 0x101, 1]])) | catch | echo 'setcellwidths([[0x100, 0x101, 1]] + [[0x100, 0x101, 1]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
try | echo 'setcellwidths([[0x100, 0x101, 1]])' string(setcellwidths([[0x100, 0x101, 1]])) | catch | echo 'setcellwidths([[0x100, 0x101, 1]])' v:exception | endtry
try | echo 'setcellwidths([[0x100, 0x101, 3]])' string(setcellwidths([[0x100, 0x101, 3]])) | catch | echo 'setcellwidths([[0x100, 0x101, 3]])' v:exception | endtry
try | echo 'getcellwidths()' string(getcellwidths()) | catch | echo 'getcellwidths()' v:exception | endtry
"---
set fillchars=vert:\u2502
try | call setcellwidths([[0x2502, 0x2502, 2]]) | catch | echo v:exception | endtry
echo getcellwidths()
"---
set fillchars=vert:│
try | call setcellwidths([[0x2502, 0x2502, 2]]) | catch | echo v:exception | endtry
echo getcellwidths()
"---
set fillchars=vert:│
call setcellwidths([[0x2502, 0x2502, 1]])
echo getcellwidths()
"---
call setcellwidths([[0x2502, 0x2502, 2]])
try | set fillchars=vert:│ | catch | echo v:exception | endtry
echo &fcs
"---
split
setlocal fillchars=fold:─
wincmd w
try | call setcellwidths([[0x2500, 0x2500, 2]]) | catch | echo v:exception | endtry
echo getcellwidths()
"---
call setcellwidths([[0x2600, 0x2600, 2]])
call setline(1, repeat('☀', 50))
normal! $
echo col('.') virtcol('.') virtcol('$')
call setcellwidths([])
echo virtcol('.') virtcol('$')
"---
call setline(1, repeat('☀', 50))
normal! $
call setcellwidths([[0x2600, 0x2600, 2]])
echo virtcol('.') virtcol('$') strdisplaywidth(getline(1))
"---
call setcellwidths([[0x2600, 0x2600, 2]])
call setline(1, 'a☀b')
normal! 0lx
echo getline(1) virtcol('$')
normal! 0
echo searchpos('b') virtcol('.')
"---
call setcellwidths([[0x2600, 0x2600, 2]])
echo printf('%-4s|', '☀') printf('%4s|', '☀')
