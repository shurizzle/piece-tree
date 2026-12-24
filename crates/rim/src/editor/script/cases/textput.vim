call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! P
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! gp
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! gP
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! 2p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! 3P
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "ap
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "aP
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "bp
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "bP
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! 2"bgp
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "cp
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "cP
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! 2"cp
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "bgP
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "cgp
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! ]p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! [p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "b]p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "b[p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "b]P
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "a]p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "_p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "zp
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "%p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "#p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "/p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! ":p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "0p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "1p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "-p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! viwp
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! viwP
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! Vp
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! VP
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "bVp
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "bviwp
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! "cviwp
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
execute "normal! \<C-V>jlp"
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
execute "normal! \<C-V>jl\"bp"
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
execute "normal! \<C-V>jl\"cP"
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
put
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
put!
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
put a
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
put b
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
1put c
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
0put a
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
put _
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
put z
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
$put ='xx'
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
put =['e1', 'e2']
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
put %
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
put :
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
execute "normal! \"='ex'\<CR>p"
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
execute "normal! \"='e1\ne2'\<CR>p"
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
execute "normal! \"='e1\n'\<CR>P"
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
execute "normal! \"=['l1', 'l2']\<CR>p"
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
execute "normal! a\<C-R>\<C-O>a\<Esc>"
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
execute "normal! a\<C-R>\<C-P>b\<Esc>"
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
execute "normal! a\<C-R>\<C-O>c\<Esc>"
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
execute "normal! a\<C-R>a\<Esc>"
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
execute "normal! a\<C-R>b\<Esc>"
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
execute "normal! a\<C-R>\<C-R>b\<Esc>"
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
execute "normal! ixy\<Esc>"
normal! 1G
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! ".p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
execute "normal! ixy\<Esc>"
normal! 1G
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! ".P
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
execute "normal! ixy\<Esc>"
normal! 1G
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! 2".p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
execute "normal! ixy\<Esc>"
normal! 1G
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
put .
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
execute "normal! ixy\<Esc>"
normal! 1G
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
put! .
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
execute "normal! ixy\<Esc>"
normal! 1G
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! viw".p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
execute "normal! ixy\<Esc>"
normal! 1G
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! V".p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
execute "normal! ixy\<CR>z\<Esc>"
normal! 1G
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! ".p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
execute "normal! ixy\<CR>z\<Esc>"
normal! 1G
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! ".P
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
execute "normal! ixy\<CR>z\<Esc>"
normal! 1G
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! 2".p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
execute "normal! ixy\<CR>z\<Esc>"
normal! 1G
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
put .
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
execute "normal! ixy\<CR>z\<Esc>"
normal! 1G
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
put! .
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
execute "normal! ixy\<CR>z\<Esc>"
normal! 1G
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! viw".p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
execute "normal! ixy\<CR>z\<Esc>"
normal! 1G
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
normal! V".p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * echo "pre" v:event.regcontents getline(1, "$")
normal! p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPost * echo "post" v:event.regcontents getline(1, "$")
normal! "bp
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * echo "pre"
normal! ixy
normal! ".p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * call setreg(v:event.regname, "new")
autocmd TextPutPost * echo v:event.regcontents
normal! "ap
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * call setreg('"', ["n1", "n2"])
autocmd TextPutPost * echo v:event.regcontents v:event.regtype
normal! p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * call setreg('"', "new")
autocmd TextPutPost * echo v:event.regcontents
normal! viwp
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * call setreg("b", "new")
put b
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * call setreg(":", "new")
normal! ":p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * call setline(1, "x")
normal! p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPost * call setline(1, "x")
normal! p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * normal! x
normal! p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPost * normal! p
normal! p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * let v:event.regname = "q"
normal! p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * call add(v:event.regcontents, "q")
normal! p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * let v:event.new = 1
normal! p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * throw "oops"
normal! p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * throw "oops"
try
  normal! p
catch
  echo "caught" v:exception
endtry
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPost * echoerr "bad"
put a
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * call nosuch()
normal! p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * echo "pre" v:event.regname | put b
normal! p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * echo "pre" v:event.regname
autocmd TextPutPost * echo "post" v:event.regname
autocmd TextYankPost * echo "yank" v:event.regname | normal! "bp
normal! yy
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPost * let g:ev = copy(v:event)
normal! p
echo v:event g:ev.regname g:ev.visual
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre,TextPutPost * echo "put" getpos("'[") getpos("']")
lockmarks normal! p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre,TextPutPost * echo "put" getpos("'[") getpos("']")
lockmarks put b
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre,TextPutPost * echo "put" getpos("'[") getpos("']")
normal! "bp
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPost *.txt echo "txt"
autocmd TextPutPost <buffer> echo "buf" expand("<abuf>") expand("<afile>")
normal! p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPost * echo "post"
noautocmd normal! p
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPost * echo "post"
set eventignore=TextPutPre
normal! p
set eventignore=TextPutPost
normal! p
set eventignore=
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
autocmd TextPutPre * call setreg("x", "y")
normal! p
undo
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
echo @x
"---
call setline(1, ["one two", "  three four", "five six"])
call setreg("a", "chr")
call setreg("b", ["l1", "l2"])
call setreg("c", ["b1", "bb2"], "b")
call setreg('"', "unn")
normal! 2G4|
function! H(ev)
  echo a:ev v:event.operator v:event.regname v:event.regtype v:event.visual v:event.regcontents
  echo a:ev getline(1, "$") getcurpos()
endfunction
autocmd TextPutPre * call H("pre")
autocmd TextPutPost * call H("post")
setlocal nomodifiable
normal! p
put a
echo getline(1, "$")
echo getpos("'[") getpos("']") getcurpos()
