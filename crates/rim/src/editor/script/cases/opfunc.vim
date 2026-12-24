function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@e"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@e"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@e"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@e"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@iw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@iw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@iw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@iw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@j"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@j"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@j"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@j"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|2g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|2g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|2g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|2g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@2w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@2w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@2w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@2w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|3g@l"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|3g@l"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|3g@l"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|3g@l"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@$"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@$"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@$"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@$"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@vj"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@vj"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@vj"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@vj"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@Vw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@Vw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@Vw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@Vw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@\<C-V>je"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@\<C-V>je"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@\<C-V>je"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@\<C-V>je"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@}"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@}"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@}"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@}"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|Vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|Vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|Vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|Vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|\<C-V>jlg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|\<C-V>jlg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|\<C-V>jlg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|\<C-V>jlg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|\<C-V>j$g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|\<C-V>j$g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|\<C-V>j$g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|\<C-V>j$g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|veg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|veg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|veg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|veg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@0"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@0"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@0"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@0"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@ap"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@ap"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@ap"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@ap"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@\<Esc>"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@\<Esc>"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@\<Esc>"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@\<Esc>"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@iwj."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@iwj."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@iwj."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@iwj."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 1G4|g@j."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 2G3|g@j."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 4G6|g@j."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
execute "normal! 6G3|g@j."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@e"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@e"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@e"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@e"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@iw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@iw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@iw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@iw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@j"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@j"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@j"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@j"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|2g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|2g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|2g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|2g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@2w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@2w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@2w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@2w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|3g@l"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|3g@l"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|3g@l"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|3g@l"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@$"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@$"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@$"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@$"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@vj"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@vj"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@vj"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@vj"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@Vw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@Vw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@Vw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@Vw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@\<C-V>je"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@\<C-V>je"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@\<C-V>je"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@\<C-V>je"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@}"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@}"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@}"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@}"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|Vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|Vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|Vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|Vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|\<C-V>jlg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|\<C-V>jlg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|\<C-V>jlg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|\<C-V>jlg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|\<C-V>j$g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|\<C-V>j$g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|\<C-V>j$g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|\<C-V>j$g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|veg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|veg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|veg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|veg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@0"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@0"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@0"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@0"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@ap"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@ap"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@ap"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@ap"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@\<Esc>"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@\<Esc>"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@\<Esc>"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@\<Esc>"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@iwj."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@iwj."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@iwj."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@iwj."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 1G4|g@j."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 2G3|g@j."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 4G6|g@j."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=all opfunc=Op
execute "normal! 6G3|g@j."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@e"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@e"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@e"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@e"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@iw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@iw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@iw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@iw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@j"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@j"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@j"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@j"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|2g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|2g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|2g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|2g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@2w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@2w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@2w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@2w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|3g@l"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|3g@l"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|3g@l"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|3g@l"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@$"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@$"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@$"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@$"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@vj"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@vj"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@vj"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@vj"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@Vw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@Vw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@Vw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@Vw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@\<C-V>je"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@\<C-V>je"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@\<C-V>je"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@\<C-V>je"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@}"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@}"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@}"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@}"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|Vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|Vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|Vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|Vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|\<C-V>jlg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|\<C-V>jlg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|\<C-V>jlg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|\<C-V>jlg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|\<C-V>j$g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|\<C-V>j$g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|\<C-V>j$g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|\<C-V>j$g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|veg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|veg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|veg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|veg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@0"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@0"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@0"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@0"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@ap"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@ap"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@ap"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@ap"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@\<Esc>"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@\<Esc>"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@\<Esc>"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@\<Esc>"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@iwj."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@iwj."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@iwj."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@iwj."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 1G4|g@j."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 2G3|g@j."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 4G6|g@j."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set sel=exclusive opfunc=Op
execute "normal! 6G3|g@j."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@e"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@e"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@e"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@e"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@iw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@iw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@iw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@iw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@j"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@j"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@j"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@j"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|2g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|2g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|2g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|2g@g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@2w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@2w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@2w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@2w"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|3g@l"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|3g@l"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|3g@l"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|3g@l"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@$"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@$"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@$"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@$"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@vj"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@vj"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@vj"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@vj"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@Vw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@Vw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@Vw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@Vw"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@\<C-V>je"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@\<C-V>je"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@\<C-V>je"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@\<C-V>je"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@}"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@}"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@}"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@}"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|Vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|Vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|Vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|Vjg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|\<C-V>jlg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|\<C-V>jlg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|\<C-V>jlg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|\<C-V>jlg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|\<C-V>j$g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|\<C-V>j$g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|\<C-V>j$g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|\<C-V>j$g@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|veg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|veg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|veg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|veg@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@0"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@0"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@0"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@0"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@ap"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@ap"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@ap"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@ap"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@@"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@\<Esc>"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@\<Esc>"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@\<Esc>"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@\<Esc>"
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@iwj."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@iwj."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@iwj."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@iwj."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 1G4|g@j."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 2G3|g@j."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 4G6|g@j."
echo getcurpos() v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set ve=onemore sel=old opfunc=Op
execute "normal! 6G3|g@j."
echo getcurpos() v:operator
"---
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
execute "normal! g@w"
echo v:operator
set opfunc=
execute "normal! g@w"
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
let &opfunc = function("Op")
set opfunc?
normal! g@w
"---
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
let &opfunc = {t -> execute("echo \"lambda\" t", "")}
echo &opfunc
normal! g@j
"---
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc={t\ ->\ execute("echo\ t",\ "")}
echo &opfunc
normal! g@w
"---
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
function! s:Loc(t)
  echo "loc" a:t
endfunction
set opfunc=s:Loc
echo &opfunc =~ "Loc"
normal! g@w
let &opfunc = function("s:Loc")
normal! g@j
"---
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
function! P(x, t)
  echo a:x a:t
endfunction
let &opfunc = function("P", ["part"])
echo &opfunc
normal! Vg@
"---
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=NoSuch
normal! g@w
echo "after"
"---
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=123
echo &opfunc
"---
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
let &opfunc = 0
echo &opfunc
"---
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
let &opfunc = []
echo &opfunc
"---
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
function! E(t) abort
  echo "in"
  call nosuch()
  echo "not"
endfunction
set opfunc=E
normal! g@w
echo "next"
"---
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
function! T(t)
  throw "oops"
endfunction
set opfunc=T
try
  normal! g@w
catch
  echo v:exception
endtry
"---
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
function! Up(t)
  if a:t == "line"
    '[,']s/^/> /
  else
    normal! `[v`]U
  endif
endfunction
set opfunc=Up
normal! g@w
echo getline(1) getcurpos()
normal! w.
echo getline(1)
normal! j2.
echo getline(1, 3)
normal! u
echo getline(1, 3)
normal! 5Gg@g@
echo getline(5, 6)
normal! j.
echo getline(5, 6)
"---
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
function! X(t)
  normal! x
  echo a:t
endfunction
set opfunc=X
normal! g@l
echo getline(1)
normal! .
echo getline(1)
"---
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
function! V(t)
  set ve=all
  echo a:t &ve
endfunction
set opfunc=V
normal! g@w
echo &ve
normal! dw
echo v:operator
normal! yy
echo v:operator
normal! x
echo v:operator
normal! guw
echo v:operator
normal! vg@
echo v:operator
"---
function! Op(type) abort
  echo a:type getpos("'[") getpos("']") getcurpos() mode(1) v:operator
endfunction
call setline(1, ["one two three", "  four five", "", "six\tseven eight", "nine ten", "äöü ëï end"])
set opfunc=Op
nnoremap <expr> Q "\<Cmd>set opfunc=Op\<CR>g@"
normal Qw
normal QQ
normal 2Qj
